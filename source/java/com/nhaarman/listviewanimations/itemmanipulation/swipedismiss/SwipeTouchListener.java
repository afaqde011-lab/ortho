package com.nhaarman.listviewanimations.itemmanipulation.swipedismiss;

import android.R;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import com.nhaarman.listviewanimations.itemmanipulation.TouchEventHandler;
import com.nhaarman.listviewanimations.util.AdapterViewUtil;
import com.nhaarman.listviewanimations.util.ListViewWrapper;
import com.nineoldandroids.animation.Animator;
import com.nineoldandroids.animation.AnimatorListenerAdapter;
import com.nineoldandroids.animation.AnimatorSet;
import com.nineoldandroids.animation.ObjectAnimator;
import com.nineoldandroids.view.ViewHelper;
import com.sun.mail.imap.IMAPStore;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class SwipeTouchListener implements View.OnTouchListener, TouchEventHandler {
    private static final String ALPHA = "alpha";
    private static final int MIN_FLING_VELOCITY_FACTOR = 16;
    private static final String TRANSLATION_X = "translationX";
    private int mActiveSwipeCount;
    private final long mAnimationTime;
    private boolean mCanDismissCurrent;
    private View mCurrentView;
    private DismissableManager mDismissableManager;
    private float mDownX;
    private float mDownY;
    private final ListViewWrapper mListViewWrapper;
    private final int mMaxFlingVelocity;
    private final int mMinFlingVelocity;
    private float mMinimumAlpha;
    private boolean mParentIsHorizontalScrollContainer;
    private final int mSlop;
    private boolean mSwiping;
    private View mSwipingView;
    private int mTouchChildResId;
    private VelocityTracker mVelocityTracker;
    private int mViewWidth = 1;
    private int mCurrentPosition = -1;
    private int mVirtualListCount = -1;
    private boolean mSwipeEnabled = true;

    private class FlingAnimatorListener extends AnimatorListenerAdapter {
        private final int mPosition;
        private final View mView;

        private FlingAnimatorListener(View view, int i) {
            this.mView = view;
            this.mPosition = i;
        }

        @Override // com.nineoldandroids.animation.AnimatorListenerAdapter, com.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            SwipeTouchListener.access$210(SwipeTouchListener.this);
            SwipeTouchListener.this.afterViewFling(this.mView, this.mPosition);
        }
    }

    private class RestoreAnimatorListener extends AnimatorListenerAdapter {
        private final int mPosition;
        private final View mView;

        private RestoreAnimatorListener(View view, int i) {
            this.mView = view;
            this.mPosition = i;
        }

        @Override // com.nineoldandroids.animation.AnimatorListenerAdapter, com.nineoldandroids.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            SwipeTouchListener.access$210(SwipeTouchListener.this);
            SwipeTouchListener.this.afterCancelSwipe(this.mView, this.mPosition);
        }
    }

    protected SwipeTouchListener(ListViewWrapper listViewWrapper) {
        ViewConfiguration viewConfiguration = ViewConfiguration.get(listViewWrapper.getListView().getContext());
        this.mSlop = viewConfiguration.getScaledTouchSlop();
        this.mMinFlingVelocity = viewConfiguration.getScaledMinimumFlingVelocity() * 16;
        this.mMaxFlingVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
        this.mAnimationTime = listViewWrapper.getListView().getContext().getResources().getInteger(R.integer.config_shortAnimTime);
        this.mListViewWrapper = listViewWrapper;
    }

    static /* synthetic */ int access$210(SwipeTouchListener swipeTouchListener) {
        int i = swipeTouchListener.mActiveSwipeCount;
        swipeTouchListener.mActiveSwipeCount = i - 1;
        return i;
    }

    private void disableHorizontalScrollContainerIfNecessary(MotionEvent motionEvent, View view) {
        if (this.mParentIsHorizontalScrollContainer) {
            this.mListViewWrapper.getListView().requestDisallowInterceptTouchEvent(true);
            return;
        }
        int i = this.mTouchChildResId;
        if (i != 0) {
            this.mParentIsHorizontalScrollContainer = false;
            View viewFindViewById = view.findViewById(i);
            if (viewFindViewById == null || !getChildViewRect(this.mListViewWrapper.getListView(), viewFindViewById).contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
                return;
            }
            this.mListViewWrapper.getListView().requestDisallowInterceptTouchEvent(true);
        }
    }

    private View findDownView(MotionEvent motionEvent) {
        Rect rect = new Rect();
        int childCount = this.mListViewWrapper.getChildCount();
        int x = (int) motionEvent.getX();
        int y = (int) motionEvent.getY();
        View view = null;
        for (int i = 0; i < childCount && view == null; i++) {
            View childAt = this.mListViewWrapper.getChildAt(i);
            if (childAt != null) {
                childAt.getHitRect(rect);
                if (rect.contains(x, y)) {
                    view = childAt;
                }
            }
        }
        return view;
    }

    private void flingCurrentView(boolean z) {
        View view = this.mCurrentView;
        if (view != null) {
            flingView(view, this.mCurrentPosition, z);
        }
    }

    private void flingView(View view, int i, boolean z) {
        if (this.mViewWidth < 2) {
            this.mViewWidth = this.mListViewWrapper.getListView().getWidth();
        }
        View swipeView = getSwipeView(view);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(swipeView, TRANSLATION_X, z ? this.mViewWidth : -this.mViewWidth);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(swipeView, ALPHA, 0.0f);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2);
        animatorSet.setDuration(this.mAnimationTime);
        animatorSet.addListener(new FlingAnimatorListener(view, i));
        animatorSet.start();
    }

    private static Rect getChildViewRect(View view, View view2) {
        Rect rect = new Rect(view2.getLeft(), view2.getTop(), view2.getRight(), view2.getBottom());
        boolean zEquals = view.equals(view2);
        View view3 = view2;
        if (!zEquals) {
            while (true) {
                ViewGroup viewGroup = (ViewGroup) view3.getParent();
                if (viewGroup.equals(view)) {
                    break;
                }
                rect.offset(viewGroup.getLeft(), viewGroup.getTop());
                view3 = viewGroup;
            }
        }
        return rect;
    }

    private boolean handleCancelEvent() {
        View view;
        if (this.mVelocityTracker != null && (view = this.mCurrentView) != null) {
            int i = this.mCurrentPosition;
            if (i != -1 && this.mSwiping) {
                onCancelSwipe(view, i);
                restoreCurrentViewTranslation();
            }
            reset();
        }
        return false;
    }

    private boolean handleDownEvent(View view, MotionEvent motionEvent) {
        View viewFindDownView;
        if (!this.mSwipeEnabled || (viewFindDownView = findDownView(motionEvent)) == null) {
            return false;
        }
        int positionForView = AdapterViewUtil.getPositionForView(this.mListViewWrapper, viewFindDownView);
        this.mCanDismissCurrent = isDismissable(positionForView);
        if (this.mCurrentPosition == positionForView || positionForView >= this.mVirtualListCount) {
            return false;
        }
        if (view != null) {
            view.onTouchEvent(motionEvent);
        }
        disableHorizontalScrollContainerIfNecessary(motionEvent, viewFindDownView);
        this.mDownX = motionEvent.getX();
        this.mDownY = motionEvent.getY();
        this.mCurrentView = viewFindDownView;
        this.mSwipingView = getSwipeView(viewFindDownView);
        this.mCurrentPosition = positionForView;
        VelocityTracker velocityTrackerObtain = VelocityTracker.obtain();
        this.mVelocityTracker = velocityTrackerObtain;
        velocityTrackerObtain.addMovement(motionEvent);
        return true;
    }

    private boolean handleMoveEvent(View view, MotionEvent motionEvent) {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker != null && this.mCurrentView != null) {
            velocityTracker.addMovement(motionEvent);
            float x = motionEvent.getX() - this.mDownX;
            float y = motionEvent.getY() - this.mDownY;
            if (Math.abs(x) > this.mSlop && Math.abs(x) > Math.abs(y)) {
                if (!this.mSwiping) {
                    this.mActiveSwipeCount++;
                    onStartSwipe(this.mCurrentView, this.mCurrentPosition);
                }
                this.mSwiping = true;
                this.mListViewWrapper.getListView().requestDisallowInterceptTouchEvent(true);
                if (view != null) {
                    MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
                    motionEventObtain.setAction((motionEvent.getActionIndex() << 8) | 3);
                    view.onTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                }
            }
            if (this.mSwiping) {
                if (this.mCanDismissCurrent) {
                    ViewHelper.setTranslationX(this.mSwipingView, x);
                    ViewHelper.setAlpha(this.mSwipingView, Math.max(this.mMinimumAlpha, Math.min(1.0f, 1.0f - ((Math.abs(x) * 2.0f) / this.mViewWidth))));
                } else {
                    ViewHelper.setTranslationX(this.mSwipingView, x * 0.1f);
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x004d  */
    /* JADX WARN: Code duplicated, block: B:16:0x004f  */
    /* JADX WARN: Code duplicated, block: B:27:0x006f  */
    private boolean handleUpEvent(MotionEvent motionEvent) {
        boolean z;
        boolean z2;
        if (this.mVelocityTracker != null && this.mCurrentView != null) {
            if (this.mSwiping) {
                if (this.mCanDismissCurrent) {
                    float x = motionEvent.getX() - this.mDownX;
                    this.mVelocityTracker.addMovement(motionEvent);
                    this.mVelocityTracker.computeCurrentVelocity(IMAPStore.RESPONSE);
                    float fAbs = Math.abs(this.mVelocityTracker.getXVelocity());
                    float fAbs2 = Math.abs(this.mVelocityTracker.getYVelocity());
                    if (Math.abs(x) > this.mViewWidth / 2) {
                        if (x > 0.0f) {
                            z = true;
                        } else {
                            z = false;
                        }
                    } else if (this.mMinFlingVelocity > fAbs || fAbs > this.mMaxFlingVelocity || fAbs2 >= fAbs) {
                        z = false;
                        z2 = false;
                    } else if (this.mVelocityTracker.getXVelocity() > 0.0f) {
                        z = true;
                    } else {
                        z = false;
                    }
                    z2 = true;
                } else {
                    z = false;
                    z2 = false;
                }
                if (z2) {
                    beforeViewFling(this.mCurrentView, this.mCurrentPosition);
                    if (willLeaveDataSetOnFling(this.mCurrentView, this.mCurrentPosition)) {
                        this.mVirtualListCount--;
                    }
                    flingCurrentView(z);
                } else {
                    onCancelSwipe(this.mCurrentView, this.mCurrentPosition);
                    restoreCurrentViewTranslation();
                }
            }
            reset();
        }
        return false;
    }

    private boolean isDismissable(int i) {
        if (this.mListViewWrapper.getAdapter() == null) {
            return false;
        }
        if (this.mDismissableManager == null) {
            return true;
        }
        return this.mDismissableManager.isDismissable(this.mListViewWrapper.getAdapter().getItemId(i), i);
    }

    private void reset() {
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
        }
        this.mVelocityTracker = null;
        this.mDownX = 0.0f;
        this.mDownY = 0.0f;
        this.mCurrentView = null;
        this.mSwipingView = null;
        this.mCurrentPosition = -1;
        this.mSwiping = false;
        this.mCanDismissCurrent = false;
    }

    private void restoreCurrentViewTranslation() {
        if (this.mCurrentView == null) {
            return;
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.mSwipingView, TRANSLATION_X, 0.0f);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this.mSwipingView, ALPHA, 1.0f);
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2);
        animatorSet.setDuration(this.mAnimationTime);
        animatorSet.addListener(new RestoreAnimatorListener(this.mCurrentView, this.mCurrentPosition));
        animatorSet.start();
    }

    protected void afterCancelSwipe(View view, int i) {
    }

    protected abstract void afterViewFling(View view, int i);

    protected void beforeViewFling(View view, int i) {
    }

    public void disableSwipe() {
        this.mSwipeEnabled = false;
    }

    public void enableSwipe() {
        this.mSwipeEnabled = true;
    }

    public void fling(int i) {
        int firstVisiblePosition = this.mListViewWrapper.getFirstVisiblePosition();
        int lastVisiblePosition = this.mListViewWrapper.getLastVisiblePosition();
        if (i < firstVisiblePosition || i > lastVisiblePosition) {
            throw new IllegalArgumentException("View for position " + i + " not visible!");
        }
        View viewForPosition = AdapterViewUtil.getViewForPosition(this.mListViewWrapper, i);
        if (viewForPosition == null) {
            throw new IllegalStateException("No view found for position " + i);
        }
        flingView(viewForPosition, i, true);
        this.mActiveSwipeCount++;
        this.mVirtualListCount--;
    }

    protected int getActiveSwipeCount() {
        return this.mActiveSwipeCount;
    }

    public ListViewWrapper getListViewWrapper() {
        return this.mListViewWrapper;
    }

    protected View getSwipeView(View view) {
        return view;
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.TouchEventHandler
    public boolean isInteracting() {
        return this.mSwiping;
    }

    public boolean isSwiping() {
        return this.mSwiping;
    }

    public void notifyDataSetChanged() {
        if (this.mListViewWrapper.getAdapter() != null) {
            this.mVirtualListCount = this.mListViewWrapper.getCount() - this.mListViewWrapper.getHeaderViewsCount();
        }
    }

    protected void onCancelSwipe(View view, int i) {
    }

    protected void onStartSwipe(View view, int i) {
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        if (this.mListViewWrapper.getAdapter() == null) {
            return false;
        }
        if (this.mVirtualListCount == -1 || this.mActiveSwipeCount == 0) {
            this.mVirtualListCount = this.mListViewWrapper.getCount() - this.mListViewWrapper.getHeaderViewsCount();
        }
        if (this.mViewWidth < 2) {
            this.mViewWidth = this.mListViewWrapper.getListView().getWidth();
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            return handleDownEvent(view, motionEvent);
        }
        if (actionMasked == 1) {
            return handleUpEvent(motionEvent);
        }
        if (actionMasked == 2) {
            return handleMoveEvent(view, motionEvent);
        }
        if (actionMasked != 3) {
            return false;
        }
        return handleCancelEvent();
    }

    @Override // com.nhaarman.listviewanimations.itemmanipulation.TouchEventHandler
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return onTouch(null, motionEvent);
    }

    protected void restoreViewPresentation(View view) {
        View swipeView = getSwipeView(view);
        ViewHelper.setAlpha(swipeView, 1.0f);
        ViewHelper.setTranslationX(swipeView, 0.0f);
    }

    public void setDismissableManager(DismissableManager dismissableManager) {
        this.mDismissableManager = dismissableManager;
    }

    public void setMinimumAlpha(float f) {
        this.mMinimumAlpha = f;
    }

    public void setParentIsHorizontalScrollContainer() {
        this.mParentIsHorizontalScrollContainer = true;
        this.mTouchChildResId = 0;
    }

    public void setTouchChild(int i) {
        this.mTouchChildResId = i;
        this.mParentIsHorizontalScrollContainer = false;
    }

    protected abstract boolean willLeaveDataSetOnFling(View view, int i);
}
