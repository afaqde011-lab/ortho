package com.marshalchen.ultimaterecyclerview;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.view.animation.TranslateAnimation;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.core.view.ViewCompat;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.StaggeredGridLayoutManager;
import androidx.swiperefreshlayout.widget.SwipeRefreshLayout;
import com.marshalchen.ultimaterecyclerview.ui.DividerItemDecoration;
import com.marshalchen.ultimaterecyclerview.ui.VerticalSwipeRefreshLayout;
import com.marshalchen.ultimaterecyclerview.ui.emptyview.emptyViewOnShownListener;
import com.marshalchen.ultimaterecyclerview.ui.floatingactionbutton.FloatingActionButton;
import com.marshalchen.ultimaterecyclerview.ui.floatingactionbutton.FloatingActionsMenu;
import com.marshalchen.ultimaterecyclerview.uiUtils.RecyclerViewPositionHelper;
import com.marshalchen.ultimaterecyclerview.uiUtils.SavedStateScrolling;

/* JADX INFO: loaded from: classes5.dex */
public class UltimateRecyclerView extends FrameLayout implements Scrollable {
    public static int EMPTY_CLEAR_ALL = 0;
    public static int EMPTY_KEEP_HEADER = 2;
    public static int EMPTY_KEEP_HEADER_AND_LOARMORE = 3;
    public static int EMPTY_SHOW_LOADMORE_ONLY = 1;
    private static final int SCROLLBARS_HORIZONTAL = 2;
    private static final int SCROLLBARS_NONE = 0;
    private static final int SCROLLBARS_VERTICAL = 1;
    public static int STARTWITH_OFFLINE_ITEMS = 0;
    public static int STARTWITH_ONLINE_ITEMS = 1;
    private static boolean isParallaxHeader = false;
    private final float SCROLL_MULTIPLIER;
    private boolean automaticLoadMoreEnabled;
    protected FloatingActionButton defaultFloatingActionButton;
    protected int[] defaultSwipeToDismissColors;
    private LayoutInflater inflater;
    private boolean isFirstLoadingOnlineAdapter;
    private int lastVisibleItemPosition;
    protected LAYOUT_MANAGER_TYPE layoutManagerType;
    private UltimateViewAdapter mAdapter;
    private ObservableScrollViewCallbacks mCallbacks;
    private SparseIntArray mChildrenHeights;
    protected boolean mClipToPadding;
    private boolean mDragging;
    protected ViewStub mEmpty;
    protected int mEmptyId;
    protected View mEmptyView;
    protected emptyViewOnShownListener mEmptyViewListener;
    private boolean mFirstScroll;
    private int mFirstVisibleItem;
    protected int mFloatingButtonId;
    protected View mFloatingButtonView;
    protected ViewStub mFloatingButtonViewStub;
    private CustomRelativeWrapper mHeader;
    private boolean mIntercepted;
    private boolean mIsLoadMoreWidgetEnabled;
    private View mLoadMoreView;
    private ObservableScrollState mObservableScrollState;
    protected RecyclerView.OnScrollListener mOnScrollListener;
    protected int mPadding;
    protected int mPaddingBottom;
    protected int mPaddingLeft;
    protected int mPaddingRight;
    protected int mPaddingTop;
    private OnParallaxScroll mParallaxScroll;
    private int mPrevFirstVisibleChildHeight;
    private int mPrevFirstVisiblePosition;
    private MotionEvent mPrevMoveEvent;
    private int mPrevScrollY;
    private int mPrevScrolledChildrenHeight;
    public RecyclerView mRecyclerView;
    private RecyclerViewPositionHelper mRecyclerViewHelper;
    private float mScrollMultiplier;
    private int mScrollY;
    private int mScrollbarsStyle;
    public VerticalSwipeRefreshLayout mSwipeRefreshLayout;
    private int mTotalItemCount;
    private int mTotalYScrolled;
    private ViewGroup mTouchInterceptionViewGroup;
    private int mVisibleItemCount;
    private int[] mlastPositionsStaggeredGridLayout;
    private OnLoadMoreListener onLoadMoreListener;
    private int policy_empty;
    private int policy_init;
    private int previousTotal;
    public int showLoadMoreItemNum;

    public enum LAYOUT_MANAGER_TYPE {
        LINEAR,
        GRID,
        STAGGERED_GRID,
        PUZZLE
    }

    public interface OnLoadMoreListener {
        void loadMore(int i, int i2);
    }

    public interface OnParallaxScroll {
        void onParallaxScroll(float f, float f2, View view);
    }

    public UltimateRecyclerView(Context context) {
        super(context);
        this.automaticLoadMoreEnabled = false;
        this.mPrevFirstVisibleChildHeight = -1;
        this.mChildrenHeights = new SparseIntArray();
        this.mIsLoadMoreWidgetEnabled = false;
        this.defaultSwipeToDismissColors = null;
        this.showLoadMoreItemNum = 3;
        this.SCROLL_MULTIPLIER = 0.5f;
        this.isFirstLoadingOnlineAdapter = false;
        this.mVisibleItemCount = 0;
        this.mTotalItemCount = 0;
        this.previousTotal = 0;
        this.mScrollMultiplier = 0.5f;
        initViews();
    }

    public UltimateRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.automaticLoadMoreEnabled = false;
        this.mPrevFirstVisibleChildHeight = -1;
        this.mChildrenHeights = new SparseIntArray();
        this.mIsLoadMoreWidgetEnabled = false;
        this.defaultSwipeToDismissColors = null;
        this.showLoadMoreItemNum = 3;
        this.SCROLL_MULTIPLIER = 0.5f;
        this.isFirstLoadingOnlineAdapter = false;
        this.mVisibleItemCount = 0;
        this.mTotalItemCount = 0;
        this.previousTotal = 0;
        this.mScrollMultiplier = 0.5f;
        initAttrs(attributeSet);
        initViews();
    }

    public UltimateRecyclerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.automaticLoadMoreEnabled = false;
        this.mPrevFirstVisibleChildHeight = -1;
        this.mChildrenHeights = new SparseIntArray();
        this.mIsLoadMoreWidgetEnabled = false;
        this.defaultSwipeToDismissColors = null;
        this.showLoadMoreItemNum = 3;
        this.SCROLL_MULTIPLIER = 0.5f;
        this.isFirstLoadingOnlineAdapter = false;
        this.mVisibleItemCount = 0;
        this.mTotalItemCount = 0;
        this.previousTotal = 0;
        this.mScrollMultiplier = 0.5f;
        initAttrs(attributeSet);
        initViews();
    }

    public void setRecylerViewBackgroundColor(int i) {
        this.mRecyclerView.setBackgroundColor(i);
    }

    protected void initViews() {
        LayoutInflater layoutInflater = (LayoutInflater) getContext().getSystemService("layout_inflater");
        this.inflater = layoutInflater;
        View viewInflate = layoutInflater.inflate(R.layout.ultimate_recycler_view_layout, this);
        this.mRecyclerView = (RecyclerView) viewInflate.findViewById(R.id.ultimate_list);
        this.mSwipeRefreshLayout = (VerticalSwipeRefreshLayout) viewInflate.findViewById(R.id.swipe_refresh_layout);
        setScrollbars();
        this.mSwipeRefreshLayout.setEnabled(false);
        RecyclerView recyclerView = this.mRecyclerView;
        if (recyclerView != null) {
            recyclerView.setClipToPadding(this.mClipToPadding);
            int i = this.mPadding;
            if (i != -1.1f) {
                this.mRecyclerView.setPadding(i, i, i, i);
            } else {
                this.mRecyclerView.setPadding(this.mPaddingLeft, this.mPaddingTop, this.mPaddingRight, this.mPaddingBottom);
            }
        }
        this.defaultFloatingActionButton = (FloatingActionButton) viewInflate.findViewById(R.id.defaultFloatingActionButton);
        setDefaultScrollListener();
        ViewStub viewStub = (ViewStub) viewInflate.findViewById(R.id.emptyview);
        this.mEmpty = viewStub;
        int i2 = this.mEmptyId;
        if (i2 != 0) {
            viewStub.setLayoutResource(i2);
            this.mEmptyView = this.mEmpty.inflate();
            this.mEmpty.setVisibility(8);
        }
        ViewStub viewStub2 = (ViewStub) viewInflate.findViewById(R.id.floatingActionViewStub);
        this.mFloatingButtonViewStub = viewStub2;
        viewStub2.setLayoutResource(this.mFloatingButtonId);
    }

    public View getEmptyView() {
        return this.mEmptyView;
    }

    private void setPolicies(int i, int i2) {
        this.policy_empty = i;
        this.policy_init = i2;
    }

    public void setInflater(LayoutInflater layoutInflater) {
        this.inflater = layoutInflater;
    }

    private void setEmptyView(int i) {
        if (this.mEmptyView == null && i > 0) {
            this.mEmptyId = i;
            this.mEmpty.setLayoutResource(i);
            this.mEmpty.setLayoutInflater(this.inflater);
            this.mEmptyView = this.mEmpty.inflate();
            return;
        }
        Log.d("View", "unabled to set empty view because the empty has been set");
    }

    private void setEmptyView(View view) {
        if (view != null) {
            this.mEmptyView = view;
        }
    }

    public final void setEmptyView(int i, int i2) {
        setEmptyView(i);
        setPolicies(i2, STARTWITH_OFFLINE_ITEMS);
        this.mEmpty.setVisibility(8);
    }

    public final void setEmptyView(int i, int i2, int i3) {
        setEmptyView(i);
        setPolicies(i2, i3);
    }

    public final void setEmptyView(int i, int i2, emptyViewOnShownListener emptyviewonshownlistener) {
        setEmptyView(i);
        setPolicies(i2, STARTWITH_OFFLINE_ITEMS);
        this.mEmptyViewListener = emptyviewonshownlistener;
    }

    public final void setEmptyView(int i, int i2, int i3, emptyViewOnShownListener emptyviewonshownlistener) {
        setEmptyView(i);
        setPolicies(i2, i3);
        this.mEmptyViewListener = emptyviewonshownlistener;
    }

    public boolean showEmptyView() {
        UltimateViewAdapter ultimateViewAdapter;
        if (this.mEmpty != null && this.mEmptyView != null && (ultimateViewAdapter = this.mAdapter) != null) {
            if (ultimateViewAdapter.getEmptyViewPolicy() != EMPTY_CLEAR_ALL && this.mAdapter.getEmptyViewPolicy() != EMPTY_KEEP_HEADER) {
                return true;
            }
            this.mEmpty.setVisibility(0);
            emptyViewOnShownListener emptyviewonshownlistener = this.mEmptyViewListener;
            if (emptyviewonshownlistener == null) {
                return true;
            }
            emptyviewonshownlistener.onEmptyViewShow(this.mEmptyView);
            return true;
        }
        Log.d("View", "it is unable to show empty view");
        return false;
    }

    public void hideEmptyView() {
        ViewStub viewStub = this.mEmpty;
        if (viewStub != null && this.mEmptyView != null) {
            viewStub.setVisibility(8);
        } else {
            Log.d("View", "there is no such empty view");
        }
    }

    public void setLoadMoreView(View view) {
        if (this.mLoadMoreView != null) {
            Log.d("View", "The loading more layout has already been initiated.");
        } else if (view == null) {
            this.mLoadMoreView = LayoutInflater.from(getContext()).inflate(R.layout.bottom_progressbar, (ViewGroup) null);
            Log.d("View", "Layout Resource view is null. This system will use the default loading view instead.");
        } else {
            this.mLoadMoreView = view;
        }
    }

    public void setLoadMoreView(int i) {
        if (i > 0) {
            this.mLoadMoreView = LayoutInflater.from(getContext()).inflate(i, (ViewGroup) null);
        } else {
            Log.d("View", "Layout Resource Id is not found for load more view for ulitmaterecyclerview");
        }
    }

    public void showFloatingButtonView() {
        if (this.mFloatingButtonId != 0 && this.mFloatingButtonView == null) {
            View viewInflate = this.mFloatingButtonViewStub.inflate();
            this.mFloatingButtonView = viewInflate;
            viewInflate.setVisibility(0);
            return;
        }
        Log.d("View", "floating button cannot be inflated because it has inflated already");
    }

    protected void setScrollbars() {
        LayoutInflater layoutInflater = (LayoutInflater) getContext().getSystemService("layout_inflater");
        int i = this.mScrollbarsStyle;
        if (i == 1) {
            this.mSwipeRefreshLayout.removeView(this.mRecyclerView);
            this.mRecyclerView = (RecyclerView) layoutInflater.inflate(R.layout.vertical_recycler_view, (ViewGroup) this.mSwipeRefreshLayout, true).findViewById(R.id.ultimate_list);
        } else {
            if (i != 2) {
                return;
            }
            this.mSwipeRefreshLayout.removeView(this.mRecyclerView);
            this.mRecyclerView = (RecyclerView) layoutInflater.inflate(R.layout.horizontal_recycler_view, (ViewGroup) this.mSwipeRefreshLayout, true).findViewById(R.id.ultimate_list);
        }
    }

    protected void initAttrs(AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, R.styleable.UltimateRecyclerview);
        try {
            this.mPadding = (int) typedArrayObtainStyledAttributes.getDimension(R.styleable.UltimateRecyclerview_recyclerviewPadding, -1.1f);
            this.mPaddingTop = (int) typedArrayObtainStyledAttributes.getDimension(R.styleable.UltimateRecyclerview_recyclerviewPaddingTop, 0.0f);
            this.mPaddingBottom = (int) typedArrayObtainStyledAttributes.getDimension(R.styleable.UltimateRecyclerview_recyclerviewPaddingBottom, 0.0f);
            this.mPaddingLeft = (int) typedArrayObtainStyledAttributes.getDimension(R.styleable.UltimateRecyclerview_recyclerviewPaddingLeft, 0.0f);
            this.mPaddingRight = (int) typedArrayObtainStyledAttributes.getDimension(R.styleable.UltimateRecyclerview_recyclerviewPaddingRight, 0.0f);
            this.mClipToPadding = typedArrayObtainStyledAttributes.getBoolean(R.styleable.UltimateRecyclerview_recyclerviewClipToPadding, false);
            this.mEmptyId = typedArrayObtainStyledAttributes.getResourceId(R.styleable.UltimateRecyclerview_recyclerviewEmptyView, 0);
            this.mFloatingButtonId = typedArrayObtainStyledAttributes.getResourceId(R.styleable.UltimateRecyclerview_recyclerviewFloatingActionView, 0);
            this.mScrollbarsStyle = typedArrayObtainStyledAttributes.getInt(R.styleable.UltimateRecyclerview_recyclerviewScrollbars, 0);
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(R.styleable.UltimateRecyclerview_recyclerviewDefaultSwipeColor, 0);
            if (resourceId != 0) {
                this.defaultSwipeToDismissColors = getResources().getIntArray(resourceId);
            }
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    private void setObserableScrollListener() {
        this.mRecyclerView.removeOnScrollListener(this.mOnScrollListener);
        RecyclerView.OnScrollListener onScrollListener = new RecyclerView.OnScrollListener() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.1
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int i, int i2) {
                super.onScrolled(recyclerView, i, i2);
                UltimateRecyclerView.this.enableShoworHideToolbarAndFloatingButton(recyclerView);
            }
        };
        this.mOnScrollListener = onScrollListener;
        this.mRecyclerView.addOnScrollListener(onScrollListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scroll_load_more_detection(RecyclerView recyclerView) {
        int i;
        RecyclerView.LayoutManager layoutManager = recyclerView.getLayoutManager();
        if (this.layoutManagerType == null) {
            if (layoutManager instanceof GridLayoutManager) {
                this.layoutManagerType = LAYOUT_MANAGER_TYPE.GRID;
            } else if (layoutManager instanceof StaggeredGridLayoutManager) {
                this.layoutManagerType = LAYOUT_MANAGER_TYPE.STAGGERED_GRID;
            } else if (layoutManager instanceof LinearLayoutManager) {
                this.layoutManagerType = LAYOUT_MANAGER_TYPE.LINEAR;
            } else {
                throw new RuntimeException("Unsupported LayoutManager used. Valid ones are LinearLayoutManager, GridLayoutManager and StaggeredGridLayoutManager");
            }
        }
        this.mTotalItemCount = layoutManager.getItemCount();
        this.mVisibleItemCount = layoutManager.getChildCount();
        int i2 = AnonymousClass7.$SwitchMap$com$marshalchen$ultimaterecyclerview$UltimateRecyclerView$LAYOUT_MANAGER_TYPE[this.layoutManagerType.ordinal()];
        if (i2 == 1) {
            this.mFirstVisibleItem = this.mRecyclerViewHelper.findFirstVisibleItemPosition();
            this.lastVisibleItemPosition = this.mRecyclerViewHelper.findLastVisibleItemPosition();
        } else if (i2 == 2) {
            if (layoutManager instanceof GridLayoutManager) {
                GridLayoutManager gridLayoutManager = (GridLayoutManager) layoutManager;
                this.lastVisibleItemPosition = gridLayoutManager.findLastVisibleItemPosition();
                this.mFirstVisibleItem = gridLayoutManager.findFirstVisibleItemPosition();
            }
        } else if (i2 == 3 && (layoutManager instanceof StaggeredGridLayoutManager)) {
            StaggeredGridLayoutManager staggeredGridLayoutManager = (StaggeredGridLayoutManager) layoutManager;
            if (this.mlastPositionsStaggeredGridLayout == null) {
                this.mlastPositionsStaggeredGridLayout = new int[staggeredGridLayoutManager.getSpanCount()];
            }
            staggeredGridLayoutManager.findLastVisibleItemPositions(this.mlastPositionsStaggeredGridLayout);
            this.lastVisibleItemPosition = findMax(this.mlastPositionsStaggeredGridLayout);
            staggeredGridLayoutManager.findFirstVisibleItemPositions(this.mlastPositionsStaggeredGridLayout);
            this.mFirstVisibleItem = findMin(this.mlastPositionsStaggeredGridLayout);
        }
        if (this.automaticLoadMoreEnabled && (i = this.mTotalItemCount) > this.previousTotal) {
            this.automaticLoadMoreEnabled = false;
            this.previousTotal = i;
        }
        if (this.mTotalItemCount - this.mVisibleItemCount <= this.mFirstVisibleItem) {
            if (this.mIsLoadMoreWidgetEnabled && !this.automaticLoadMoreEnabled) {
                this.onLoadMoreListener.loadMore(this.mRecyclerView.getAdapter().getItemCount(), this.lastVisibleItemPosition);
                this.automaticLoadMoreEnabled = true;
            }
            this.mAdapter.internalExecuteLoadingView();
            this.previousTotal = this.mTotalItemCount;
        }
    }

    /* JADX INFO: renamed from: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView$7, reason: invalid class name */
    static /* synthetic */ class AnonymousClass7 {
        static final /* synthetic */ int[] $SwitchMap$com$marshalchen$ultimaterecyclerview$UltimateRecyclerView$LAYOUT_MANAGER_TYPE;

        static {
            int[] iArr = new int[LAYOUT_MANAGER_TYPE.values().length];
            $SwitchMap$com$marshalchen$ultimaterecyclerview$UltimateRecyclerView$LAYOUT_MANAGER_TYPE = iArr;
            try {
                iArr[LAYOUT_MANAGER_TYPE.LINEAR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$marshalchen$ultimaterecyclerview$UltimateRecyclerView$LAYOUT_MANAGER_TYPE[LAYOUT_MANAGER_TYPE.GRID.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$marshalchen$ultimaterecyclerview$UltimateRecyclerView$LAYOUT_MANAGER_TYPE[LAYOUT_MANAGER_TYPE.STAGGERED_GRID.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    protected void setDefaultScrollListener() {
        this.mRecyclerView.removeOnScrollListener(this.mOnScrollListener);
        RecyclerView.OnScrollListener onScrollListener = new RecyclerView.OnScrollListener() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.2
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrolled(RecyclerView recyclerView, int i, int i2) {
                super.onScrolled(recyclerView, i, i2);
                if (UltimateRecyclerView.this.mHeader != null) {
                    UltimateRecyclerView.this.mTotalYScrolled += i2;
                    if (UltimateRecyclerView.isParallaxHeader) {
                        UltimateRecyclerView ultimateRecyclerView = UltimateRecyclerView.this;
                        ultimateRecyclerView.translateHeader(ultimateRecyclerView.mTotalYScrolled);
                    }
                }
                UltimateRecyclerView.this.scroll_load_more_detection(recyclerView);
                UltimateRecyclerView.this.enableShoworHideToolbarAndFloatingButton(recyclerView);
            }
        };
        this.mOnScrollListener = onScrollListener;
        this.mRecyclerView.addOnScrollListener(onScrollListener);
    }

    public void reenableLoadmore() {
        UltimateViewAdapter ultimateViewAdapter = this.mAdapter;
        if (ultimateViewAdapter != null && this.mLoadMoreView != null) {
            ultimateViewAdapter.enableLoadMore(true);
        }
        this.mIsLoadMoreWidgetEnabled = true;
    }

    public boolean isLoadMoreEnabled() {
        return this.mIsLoadMoreWidgetEnabled;
    }

    public void disableLoadmore() {
        this.mIsLoadMoreWidgetEnabled = false;
        UltimateViewAdapter ultimateViewAdapter = this.mAdapter;
        if (ultimateViewAdapter == null || this.mLoadMoreView == null) {
            return;
        }
        ultimateViewAdapter.enableLoadMore(false);
    }

    protected void enableShoworHideToolbarAndFloatingButton(RecyclerView recyclerView) {
        int i;
        int height;
        int i2;
        int height2;
        if (this.mCallbacks == null || getChildCount() <= 0) {
            return;
        }
        int childAdapterPosition = recyclerView.getChildAdapterPosition(recyclerView.getChildAt(0));
        int childAdapterPosition2 = recyclerView.getChildAdapterPosition(recyclerView.getChildAt(recyclerView.getChildCount() - 1));
        int i3 = 0;
        int i4 = childAdapterPosition;
        while (i4 <= childAdapterPosition2) {
            try {
                View childAt = recyclerView.getChildAt(i3);
                this.mChildrenHeights.put(i4, ((this.mChildrenHeights.indexOfKey(i4) < 0 || !(childAt == null || childAt.getHeight() == this.mChildrenHeights.get(i4))) && childAt != null) ? childAt.getHeight() : 0);
                i4++;
                i3++;
            } catch (NullPointerException e) {
                e.printStackTrace();
                URLogs.e(e, "");
            }
        }
        View childAt2 = recyclerView.getChildAt(0);
        if (childAt2 != null) {
            int i5 = this.mPrevFirstVisiblePosition;
            if (i5 < childAdapterPosition) {
                if (childAdapterPosition - i5 != 1) {
                    i2 = 0;
                    for (int i6 = childAdapterPosition - 1; i6 > this.mPrevFirstVisiblePosition; i6--) {
                        if (this.mChildrenHeights.indexOfKey(i6) > 0) {
                            height2 = this.mChildrenHeights.get(i6);
                        } else {
                            height2 = childAt2.getHeight();
                        }
                        i2 += height2;
                    }
                } else {
                    i2 = 0;
                }
                this.mPrevScrolledChildrenHeight += this.mPrevFirstVisibleChildHeight + i2;
                this.mPrevFirstVisibleChildHeight = childAt2.getHeight();
            } else if (childAdapterPosition < i5) {
                if (i5 - childAdapterPosition != 1) {
                    i = 0;
                    for (int i7 = i5 - 1; i7 > childAdapterPosition; i7--) {
                        if (this.mChildrenHeights.indexOfKey(i7) > 0) {
                            height = this.mChildrenHeights.get(i7);
                        } else {
                            height = childAt2.getHeight();
                        }
                        i += height;
                    }
                } else {
                    i = 0;
                }
                this.mPrevScrolledChildrenHeight -= childAt2.getHeight() + i;
                this.mPrevFirstVisibleChildHeight = childAt2.getHeight();
            } else if (childAdapterPosition == 0) {
                this.mPrevFirstVisibleChildHeight = childAt2.getHeight();
                this.mPrevScrolledChildrenHeight = 0;
            }
            if (this.mPrevFirstVisibleChildHeight < 0) {
                this.mPrevFirstVisibleChildHeight = 0;
            }
            int top = this.mPrevScrolledChildrenHeight - childAt2.getTop();
            this.mScrollY = top;
            this.mPrevFirstVisiblePosition = childAdapterPosition;
            this.mCallbacks.onScrollChanged(top, this.mFirstScroll, this.mDragging);
            int i8 = this.mPrevScrollY;
            int i9 = this.mScrollY;
            if (i8 < i9) {
                if (this.mFirstScroll) {
                    this.mFirstScroll = false;
                    this.mObservableScrollState = ObservableScrollState.STOP;
                }
                this.mObservableScrollState = ObservableScrollState.UP;
            } else if (i9 < i8) {
                this.mObservableScrollState = ObservableScrollState.DOWN;
            } else {
                this.mObservableScrollState = ObservableScrollState.STOP;
            }
            if (this.mFirstScroll) {
                this.mFirstScroll = false;
            }
            this.mPrevScrollY = this.mScrollY;
        }
    }

    public void setOnScrollListener(RecyclerView.OnScrollListener onScrollListener) {
        this.mRecyclerView.setOnScrollListener(onScrollListener);
    }

    public void addOnScrollListener(RecyclerView.OnScrollListener onScrollListener) {
        this.mRecyclerView.addOnScrollListener(onScrollListener);
    }

    public void removeOnScrollListener(RecyclerView.OnScrollListener onScrollListener) {
        this.mRecyclerView.removeOnScrollListener(onScrollListener);
    }

    public void addItemDividerDecoration(Context context) {
        this.mRecyclerView.addItemDecoration(new DividerItemDecoration(context, 1));
    }

    public void swapAdapter(UltimateViewAdapter ultimateViewAdapter, boolean z) {
        this.mRecyclerView.swapAdapter(ultimateViewAdapter, z);
        setAdapterInternal(ultimateViewAdapter);
    }

    public void setAdapter(UltimateViewAdapter ultimateViewAdapter) {
        this.mRecyclerView.setAdapter(ultimateViewAdapter);
        setAdapterInternal(ultimateViewAdapter);
    }

    public void addItemDecoration(RecyclerView.ItemDecoration itemDecoration) {
        this.mRecyclerView.addItemDecoration(itemDecoration);
    }

    public void addItemDecoration(RecyclerView.ItemDecoration itemDecoration, int i) {
        this.mRecyclerView.addItemDecoration(itemDecoration, i);
    }

    public void setItemAnimator(RecyclerView.ItemAnimator itemAnimator) {
        this.mRecyclerView.setItemAnimator(itemAnimator);
    }

    public RecyclerView.ItemAnimator getItemAnimator() {
        return this.mRecyclerView.getItemAnimator();
    }

    public void setDefaultOnRefreshListener(SwipeRefreshLayout.OnRefreshListener onRefreshListener) {
        this.mSwipeRefreshLayout.setEnabled(true);
        int[] iArr = this.defaultSwipeToDismissColors;
        if (iArr != null && iArr.length > 0) {
            this.mSwipeRefreshLayout.setColorSchemeColors(iArr);
        } else {
            this.mSwipeRefreshLayout.setColorSchemeResources(android.R.color.holo_blue_bright, android.R.color.holo_green_light, android.R.color.holo_orange_light, android.R.color.holo_red_light);
        }
        this.mSwipeRefreshLayout.setOnRefreshListener(onRefreshListener);
    }

    public void setDefaultSwipeToRefreshColorScheme(int... iArr) {
        this.mSwipeRefreshLayout.setColorSchemeColors(iArr);
    }

    public void setOnLoadMoreListener(OnLoadMoreListener onLoadMoreListener) {
        this.onLoadMoreListener = onLoadMoreListener;
    }

    public void setLayoutManager(RecyclerView.LayoutManager layoutManager) {
        this.mRecyclerView.setLayoutManager(layoutManager);
    }

    public RecyclerView.Adapter getAdapter() {
        return this.mRecyclerView.getAdapter();
    }

    private void setAdapterInternal(UltimateViewAdapter ultimateViewAdapter) {
        View view;
        this.mAdapter = ultimateViewAdapter;
        VerticalSwipeRefreshLayout verticalSwipeRefreshLayout = this.mSwipeRefreshLayout;
        if (verticalSwipeRefreshLayout != null) {
            verticalSwipeRefreshLayout.setRefreshing(false);
        }
        UltimateViewAdapter ultimateViewAdapter2 = this.mAdapter;
        if (ultimateViewAdapter2 != null) {
            ultimateViewAdapter2.registerAdapterDataObserver(new RecyclerView.AdapterDataObserver() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.3
                @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
                public void onItemRangeChanged(int i, int i2) {
                    super.onItemRangeChanged(i, i2);
                    UltimateRecyclerView.this.updateHelperDisplays();
                }

                @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
                public void onItemRangeInserted(int i, int i2) {
                    super.onItemRangeInserted(i, i2);
                    UltimateRecyclerView.this.updateHelperDisplays();
                }

                @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
                public void onItemRangeRemoved(int i, int i2) {
                    super.onItemRangeRemoved(i, i2);
                    UltimateRecyclerView.this.updateHelperDisplays();
                }

                @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
                public void onItemRangeMoved(int i, int i2, int i3) {
                    super.onItemRangeMoved(i, i2, i3);
                    UltimateRecyclerView.this.updateHelperDisplays();
                }

                @Override // androidx.recyclerview.widget.RecyclerView.AdapterDataObserver
                public void onChanged() {
                    super.onChanged();
                    UltimateRecyclerView.this.updateHelperDisplays();
                }
            });
        }
        this.mRecyclerViewHelper = RecyclerViewPositionHelper.createHelper(this.mRecyclerView);
        this.mAdapter.setEmptyViewPolicy(this.policy_empty);
        this.mAdapter.setEmptyViewOnInitPolicy(this.policy_init);
        if (this.mAdapter.getAdapterItemCount() == 0 && this.policy_init == STARTWITH_OFFLINE_ITEMS) {
            showEmptyView();
        }
        if (this.policy_init == STARTWITH_ONLINE_ITEMS) {
            hideEmptyView();
        }
        if (this.mAdapter.getCustomLoadMoreView() == null && (view = this.mLoadMoreView) != null) {
            this.mAdapter.setCustomLoadMoreView(view);
            this.mAdapter.enableLoadMore(true);
            this.mAdapter.notifyDataSetChanged();
            this.mIsLoadMoreWidgetEnabled = true;
        }
        CustomRelativeWrapper customRelativeWrapper = this.mHeader;
        if (customRelativeWrapper != null) {
            this.mAdapter.setCustomHeaderView(customRelativeWrapper);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateHelperDisplays() {
        this.automaticLoadMoreEnabled = false;
        VerticalSwipeRefreshLayout verticalSwipeRefreshLayout = this.mSwipeRefreshLayout;
        if (verticalSwipeRefreshLayout != null) {
            verticalSwipeRefreshLayout.setRefreshing(false);
        }
        UltimateViewAdapter ultimateViewAdapter = this.mAdapter;
        if (ultimateViewAdapter == null) {
            return;
        }
        if (!this.isFirstLoadingOnlineAdapter) {
            this.isFirstLoadingOnlineAdapter = true;
            if (ultimateViewAdapter.getAdapterItemCount() == 0) {
                this.mEmpty.setVisibility(this.mEmptyView != null ? 8 : 0);
                return;
            } else {
                if (this.mEmptyId != 0) {
                    implementLoadMorebehavior();
                    this.mEmpty.setVisibility(8);
                    return;
                }
                return;
            }
        }
        setRefreshing(false);
        implementLoadMorebehavior();
    }

    private void implementLoadMorebehavior() {
        if (this.mAdapter.getCustomLoadMoreView() != null) {
            if (this.mAdapter.enableLoadMore()) {
                this.mAdapter.getCustomLoadMoreView().setVisibility(0);
            } else {
                this.mAdapter.getCustomLoadMoreView().setVisibility(8);
            }
        }
    }

    public void setHasFixedSize(boolean z) {
        this.mRecyclerView.setHasFixedSize(z);
    }

    public void setRefreshing(boolean z) {
        VerticalSwipeRefreshLayout verticalSwipeRefreshLayout = this.mSwipeRefreshLayout;
        if (verticalSwipeRefreshLayout != null) {
            verticalSwipeRefreshLayout.setRefreshing(z);
        }
    }

    public void enableDefaultSwipeRefresh(boolean z) {
        VerticalSwipeRefreshLayout verticalSwipeRefreshLayout = this.mSwipeRefreshLayout;
        if (verticalSwipeRefreshLayout != null) {
            verticalSwipeRefreshLayout.setEnabled(z);
        }
    }

    private int findMax(int[] iArr) {
        int i = Integer.MIN_VALUE;
        for (int i2 : iArr) {
            if (i2 > i) {
                i = i2;
            }
        }
        return i;
    }

    private int findMin(int[] iArr) {
        int i = Integer.MAX_VALUE;
        for (int i2 : iArr) {
            if (i2 != -1 && i2 < i) {
                i = i2;
            }
        }
        return i;
    }

    public void setParallaxHeader(int i) {
        setParallaxHeader(LayoutInflater.from(getContext()).inflate(i, (ViewGroup) null));
    }

    public void setParallaxHeader(View view) {
        CustomRelativeWrapper customRelativeWrapper = new CustomRelativeWrapper(view.getContext());
        this.mHeader = customRelativeWrapper;
        customRelativeWrapper.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
        this.mHeader.addView(view, new RelativeLayout.LayoutParams(-1, -1));
        isParallaxHeader = true;
    }

    public void setNormalHeader(View view) {
        setParallaxHeader(view);
        isParallaxHeader = false;
    }

    public void setOnParallaxScroll(OnParallaxScroll onParallaxScroll) {
        this.mParallaxScroll = onParallaxScroll;
        onParallaxScroll.onParallaxScroll(0.0f, 0.0f, this.mHeader);
    }

    public void translateHeader(float f) {
        float f2 = this.mScrollMultiplier * f;
        if (f < this.mHeader.getHeight()) {
            this.mHeader.setTranslationY(f2);
        } else if (f < this.mHeader.getHeight()) {
            TranslateAnimation translateAnimation = new TranslateAnimation(0.0f, 0.0f, f2, f2);
            translateAnimation.setFillAfter(true);
            translateAnimation.setDuration(0L);
            this.mHeader.startAnimation(translateAnimation);
        }
        this.mHeader.setClipY(Math.round(f2));
        if (this.mParallaxScroll != null) {
            this.mParallaxScroll.onParallaxScroll(this.mRecyclerView.findViewHolderForAdapterPosition(0) != null ? Math.min(1.0f, f2 / (this.mHeader.getHeight() * this.mScrollMultiplier)) : 1.0f, f, this.mHeader);
        }
    }

    public void setScrollMultiplier(float f) {
        this.mScrollMultiplier = f;
    }

    public float getScrollMultiplier() {
        return this.mScrollMultiplier;
    }

    public static class CustomRelativeWrapper extends RelativeLayout {
        private int mOffset;

        public CustomRelativeWrapper(Context context) {
            super(context);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            if (UltimateRecyclerView.isParallaxHeader) {
                canvas.clipRect(new Rect(getLeft(), getTop(), getRight(), getBottom() + this.mOffset));
            }
            super.dispatchDraw(canvas);
        }

        public void setClipY(int i) {
            this.mOffset = i;
            invalidate();
        }
    }

    @Override // com.marshalchen.ultimaterecyclerview.Scrollable
    public void setScrollViewCallbacks(ObservableScrollViewCallbacks observableScrollViewCallbacks) {
        this.mCallbacks = observableScrollViewCallbacks;
    }

    public void setItemViewCacheSize(int i) {
        this.mRecyclerView.setItemViewCacheSize(i);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        SavedStateScrolling savedStateScrolling = (SavedStateScrolling) parcelable;
        this.mPrevFirstVisiblePosition = savedStateScrolling.prevFirstVisiblePosition;
        this.mPrevFirstVisibleChildHeight = savedStateScrolling.prevFirstVisibleChildHeight;
        this.mPrevScrolledChildrenHeight = savedStateScrolling.prevScrolledChildrenHeight;
        this.mPrevScrollY = savedStateScrolling.prevScrollY;
        this.mScrollY = savedStateScrolling.scrollY;
        this.mChildrenHeights = savedStateScrolling.childrenHeights;
        RecyclerView.LayoutManager layoutManager = getLayoutManager();
        if (layoutManager != null) {
            int childCount = layoutManager.getChildCount();
            int i = this.mPrevScrollY;
            if (i != -1 && i < childCount) {
                layoutManager.scrollToPosition(i);
            }
        }
        super.onRestoreInstanceState(savedStateScrolling.getSuperState());
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedStateScrolling savedStateScrolling = new SavedStateScrolling(super.onSaveInstanceState());
        savedStateScrolling.prevFirstVisiblePosition = this.mPrevFirstVisiblePosition;
        savedStateScrolling.prevFirstVisibleChildHeight = this.mPrevFirstVisibleChildHeight;
        savedStateScrolling.prevScrolledChildrenHeight = this.mPrevScrolledChildrenHeight;
        savedStateScrolling.prevScrollY = this.mPrevScrollY;
        savedStateScrolling.scrollY = this.mScrollY;
        savedStateScrolling.childrenHeights = this.mChildrenHeights;
        return savedStateScrolling;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (this.mCallbacks != null) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.mDragging = true;
                this.mFirstScroll = true;
                this.mCallbacks.onDownMotionEvent();
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.mIntercepted = false;
                this.mDragging = false;
                this.mCallbacks.onUpOrCancelMotionEvent(this.mObservableScrollState);
            }
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // com.marshalchen.ultimaterecyclerview.Scrollable
    public void setTouchInterceptionViewGroup(ViewGroup viewGroup) {
        this.mTouchInterceptionViewGroup = viewGroup;
        setObserableScrollListener();
    }

    @Override // com.marshalchen.ultimaterecyclerview.Scrollable
    public void scrollVerticallyTo(int i) {
        URLogs.d("vertically");
        View childAt = getChildAt(0);
        if (childAt != null) {
            scrollVerticallyToPosition(i / childAt.getHeight());
        }
    }

    public void scrollVerticallyToPosition(int i) {
        RecyclerView.LayoutManager layoutManager = getLayoutManager();
        if (layoutManager != null && (layoutManager instanceof LinearLayoutManager)) {
            ((LinearLayoutManager) layoutManager).scrollToPositionWithOffset(i, 0);
        } else {
            layoutManager.scrollToPosition(i);
        }
    }

    @Override // com.marshalchen.ultimaterecyclerview.Scrollable
    public int getCurrentScrollY() {
        return this.mScrollY;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0099  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        URLogs.d("ev---" + motionEvent);
        if (this.mCallbacks != null) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 1) {
                this.mIntercepted = false;
                this.mDragging = false;
                this.mCallbacks.onUpOrCancelMotionEvent(this.mObservableScrollState);
            } else if (actionMasked == 2) {
                if (this.mPrevMoveEvent == null) {
                    this.mPrevMoveEvent = motionEvent;
                }
                float y = motionEvent.getY() - this.mPrevMoveEvent.getY();
                this.mPrevMoveEvent = MotionEvent.obtainNoHistory(motionEvent);
                float currentScrollY = getCurrentScrollY() - y;
                float left = 0.0f;
                if (currentScrollY <= 0.0f) {
                    if (this.mIntercepted) {
                        return false;
                    }
                    final ViewGroup viewGroup = this.mTouchInterceptionViewGroup;
                    if (viewGroup == null) {
                        viewGroup = (ViewGroup) getParent();
                    }
                    float top = 0.0f;
                    for (View view = this; view != null && view != viewGroup; view = (View) view.getParent()) {
                        left += view.getLeft() - view.getScrollX();
                        top += view.getTop() - view.getScrollY();
                    }
                    final MotionEvent motionEventObtainNoHistory = MotionEvent.obtainNoHistory(motionEvent);
                    motionEventObtainNoHistory.offsetLocation(left, top);
                    if (viewGroup.onInterceptTouchEvent(motionEventObtainNoHistory)) {
                        this.mIntercepted = true;
                        motionEventObtainNoHistory.setAction(0);
                        post(new Runnable() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.4
                            @Override // java.lang.Runnable
                            public void run() {
                                viewGroup.dispatchTouchEvent(motionEventObtainNoHistory);
                            }
                        });
                        return false;
                    }
                    return super.onTouchEvent(motionEvent);
                }
            } else if (actionMasked == 3) {
                this.mIntercepted = false;
                this.mDragging = false;
                this.mCallbacks.onUpOrCancelMotionEvent(this.mObservableScrollState);
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    public boolean toolbarIsShown(Toolbar toolbar) {
        return ViewCompat.getTranslationY(toolbar) == 0.0f;
    }

    public boolean toolbarIsHidden(Toolbar toolbar) {
        return ViewCompat.getTranslationY(toolbar) == ((float) (-toolbar.getHeight()));
    }

    @Deprecated
    public void showToolbarAndFAB(Toolbar toolbar, UltimateRecyclerView ultimateRecyclerView, int i) {
        showToolbar(toolbar, ultimateRecyclerView, i);
        showDefaultFloatingActionButton();
    }

    @Deprecated
    public void hideToolbarAndFAB(Toolbar toolbar, UltimateRecyclerView ultimateRecyclerView, int i) {
        hideToolbar(toolbar, ultimateRecyclerView, i);
        hideDefaultFloatingActionButton();
    }

    public void showToolbar(Toolbar toolbar, UltimateRecyclerView ultimateRecyclerView, int i) {
        moveToolbar(toolbar, ultimateRecyclerView, i, 0.0f);
    }

    public void hideToolbar(Toolbar toolbar, UltimateRecyclerView ultimateRecyclerView, int i) {
        moveToolbar(toolbar, ultimateRecyclerView, i, -toolbar.getHeight());
    }

    public void showView(View view, UltimateRecyclerView ultimateRecyclerView, int i) {
        moveView(view, ultimateRecyclerView, i, 0.0f);
    }

    public void hideView(View view, UltimateRecyclerView ultimateRecyclerView, int i) {
        moveView(view, ultimateRecyclerView, i, -view.getHeight());
    }

    protected void moveToolbar(final Toolbar toolbar, final UltimateRecyclerView ultimateRecyclerView, final int i, float f) {
        if (ViewCompat.getTranslationY(toolbar) == f) {
            return;
        }
        ValueAnimator duration = ValueAnimator.ofFloat(ViewCompat.getTranslationY(toolbar), f).setDuration(200L);
        duration.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.5
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ViewCompat.setTranslationY(toolbar, fFloatValue);
                ViewCompat.setTranslationY(ultimateRecyclerView, fFloatValue);
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) ultimateRecyclerView.getLayoutParams();
                marginLayoutParams.height = (((int) (-fFloatValue)) + i) - marginLayoutParams.topMargin;
                ultimateRecyclerView.requestLayout();
            }
        });
        duration.start();
    }

    protected void moveView(final View view, final UltimateRecyclerView ultimateRecyclerView, final int i, float f) {
        if (ViewCompat.getTranslationY(view) == f) {
            return;
        }
        ValueAnimator duration = ValueAnimator.ofFloat(ViewCompat.getTranslationY(view), f).setDuration(200L);
        duration.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.marshalchen.ultimaterecyclerview.UltimateRecyclerView.6
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ViewCompat.setTranslationY(view, fFloatValue);
                ViewCompat.setTranslationY(ultimateRecyclerView, fFloatValue);
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) ultimateRecyclerView.getLayoutParams();
                marginLayoutParams.height = (((int) (-fFloatValue)) + i) - marginLayoutParams.topMargin;
                ultimateRecyclerView.requestLayout();
            }
        });
        duration.start();
    }

    public FloatingActionButton getDefaultFloatingActionButton() {
        return this.defaultFloatingActionButton;
    }

    public void setDefaultFloatingActionButton(FloatingActionButton floatingActionButton) {
        this.defaultFloatingActionButton = floatingActionButton;
    }

    public View getCustomFloatingActionView() {
        return this.mFloatingButtonView;
    }

    public void showFloatingActionMenu() {
        View view = this.mFloatingButtonView;
        if (view != null) {
            ((FloatingActionsMenu) view).hide(false);
        }
    }

    public void hideFloatingActionMenu() {
        View view = this.mFloatingButtonView;
        if (view != null) {
            ((FloatingActionsMenu) view).hide(true);
        }
    }

    public void showFloatingActionButton() {
        View view = this.mFloatingButtonView;
        if (view != null) {
            ((FloatingActionButton) view).hide(false);
        }
    }

    public void hideFloatingActionButton() {
        View view = this.mFloatingButtonView;
        if (view != null) {
            ((FloatingActionButton) view).hide(true);
        }
    }

    public void showDefaultFloatingActionButton() {
        this.defaultFloatingActionButton.hide(false);
    }

    public void hideDefaultFloatingActionButton() {
        this.defaultFloatingActionButton.hide(true);
    }

    public void displayCustomFloatingActionView(boolean z) {
        View view = this.mFloatingButtonView;
        if (view != null) {
            view.setVisibility(z ? 0 : 4);
        }
    }

    public void displayDefaultFloatingActionButton(boolean z) {
        this.defaultFloatingActionButton.setVisibility(z ? 0 : 4);
    }

    public void removeItemDecoration(RecyclerView.ItemDecoration itemDecoration) {
        this.mRecyclerView.removeItemDecoration(itemDecoration);
    }

    public void addOnItemTouchListener(RecyclerView.OnItemTouchListener onItemTouchListener) {
        this.mRecyclerView.addOnItemTouchListener(onItemTouchListener);
    }

    public void removeOnItemTouchListener(RecyclerView.OnItemTouchListener onItemTouchListener) {
        this.mRecyclerView.removeOnItemTouchListener(onItemTouchListener);
    }

    public RecyclerView.LayoutManager getLayoutManager() {
        return this.mRecyclerView.getLayoutManager();
    }
}
