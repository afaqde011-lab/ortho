package it.feio.android.simplegallery;

import android.app.ActionBar;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.fragment.app.Fragment;
import com.bumptech.glide.Glide;
import com.bumptech.glide.load.resource.drawable.DrawableTransitionOptions;
import com.bumptech.glide.request.RequestOptions;
import it.feio.android.simplegallery.views.TouchImageView;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class GalleryPagerFragment extends Fragment {
    public static final String ARG_PAGE = "page";
    public static final String ARG_PATH = "path";
    private Uri mImagePath;
    private int mPageNumber;

    public static GalleryPagerFragment create(int i, Uri uri) {
        GalleryPagerFragment galleryPagerFragment = new GalleryPagerFragment();
        Bundle bundle = new Bundle();
        bundle.putInt(ARG_PAGE, i);
        bundle.putSerializable(ARG_PATH, uri.toString());
        galleryPagerFragment.setArguments(bundle);
        return galleryPagerFragment;
    }

    public int getPageNumber() {
        return this.mPageNumber;
    }

    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mPageNumber = getArguments().getInt(ARG_PAGE);
        this.mImagePath = Uri.parse(getArguments().getString(ARG_PATH));
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [android.view.View, android.widget.ImageView, it.feio.android.simplegallery.views.TouchImageView] */
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ?? touchImageView = new TouchImageView(getActivity());
        touchImageView.setLayoutParams(new ActionBar.LayoutParams(-1, -1));
        Glide.with(this).load(this.mImagePath).transition(DrawableTransitionOptions.withCrossFade()).apply(new RequestOptions().fitCenter().placeholder(new ColorDrawable(-16777216)).error(R.drawable.image_broken)).into((ImageView) touchImageView);
        return touchImageView;
    }
}
