package com.facebook.share.internal;

import android.graphics.Bitmap;
import android.net.Uri;
import com.facebook.FacebookException;
import com.facebook.FacebookSdk;
import com.facebook.internal.Utility;
import com.facebook.internal.Validate;
import com.facebook.share.model.ShareCameraEffectContent;
import com.facebook.share.model.ShareContent;
import com.facebook.share.model.ShareLinkContent;
import com.facebook.share.model.ShareMedia;
import com.facebook.share.model.ShareMediaContent;
import com.facebook.share.model.ShareOpenGraphAction;
import com.facebook.share.model.ShareOpenGraphContent;
import com.facebook.share.model.ShareOpenGraphObject;
import com.facebook.share.model.ShareOpenGraphValueContainer;
import com.facebook.share.model.SharePhoto;
import com.facebook.share.model.SharePhotoContent;
import com.facebook.share.model.ShareVideo;
import com.facebook.share.model.ShareVideoContent;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class ShareContentValidation {
    private static Validator ApiValidator;
    private static Validator DefaultValidator;
    private static Validator WebShareValidator;

    private static class ApiValidator extends Validator {
        private ApiValidator() {
            super();
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(ShareLinkContent shareLinkContent) throws FacebookException {
            if (!Utility.isNullOrEmpty(shareLinkContent.getQuote())) {
                throw new FacebookException("Cannot share link content with quote using the share api");
            }
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(ShareMediaContent shareMediaContent) throws FacebookException {
            throw new FacebookException("Cannot share ShareMediaContent using the share api");
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(SharePhoto sharePhoto) throws FacebookException {
            ShareContentValidation.validatePhotoForApi(sharePhoto, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(ShareVideoContent shareVideoContent) throws FacebookException {
            if (!Utility.isNullOrEmpty(shareVideoContent.getPlaceId())) {
                throw new FacebookException("Cannot share video content with place IDs using the share api");
            }
            if (!Utility.isNullOrEmpty(shareVideoContent.getPeopleIds())) {
                throw new FacebookException("Cannot share video content with people IDs using the share api");
            }
            if (!Utility.isNullOrEmpty(shareVideoContent.getRef())) {
                throw new FacebookException("Cannot share video content with referrer URL using the share api");
            }
        }
    }

    private static class Validator {
        private boolean isOpenGraphContent;

        private Validator() {
            this.isOpenGraphContent = false;
        }

        public boolean isOpenGraphContent() {
            return this.isOpenGraphContent;
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareCameraEffectContent shareCameraEffectContent) throws FacebookException {
            ShareContentValidation.validateCameraEffectContent(shareCameraEffectContent, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareLinkContent shareLinkContent) throws FacebookException {
            ShareContentValidation.validateLinkContent(shareLinkContent, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareMedia shareMedia) throws FacebookException {
            ShareContentValidation.validateMedium(shareMedia, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareMediaContent shareMediaContent) throws FacebookException {
            ShareContentValidation.validateMediaContent(shareMediaContent, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareOpenGraphAction shareOpenGraphAction) throws FacebookException {
            ShareContentValidation.validateOpenGraphAction(shareOpenGraphAction, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareOpenGraphContent shareOpenGraphContent) throws FacebookException {
            this.isOpenGraphContent = true;
            ShareContentValidation.validateOpenGraphContent(shareOpenGraphContent, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareOpenGraphObject shareOpenGraphObject) throws FacebookException {
            ShareContentValidation.validateOpenGraphObject(shareOpenGraphObject, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareOpenGraphValueContainer shareOpenGraphValueContainer, boolean z) throws FacebookException {
            ShareContentValidation.validateOpenGraphValueContainer(shareOpenGraphValueContainer, this, z);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(SharePhoto sharePhoto) throws FacebookException {
            ShareContentValidation.validatePhotoForNativeDialog(sharePhoto, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(SharePhotoContent sharePhotoContent) throws FacebookException {
            ShareContentValidation.validatePhotoContent(sharePhotoContent, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareVideo shareVideo) throws FacebookException {
            ShareContentValidation.validateVideo(shareVideo, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        public void validate(ShareVideoContent shareVideoContent) throws FacebookException {
            ShareContentValidation.validateVideoContent(shareVideoContent, this);
        }
    }

    private static class WebShareValidator extends Validator {
        private WebShareValidator() {
            super();
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(ShareMediaContent shareMediaContent) throws FacebookException {
            throw new FacebookException("Cannot share ShareMediaContent via web sharing dialogs");
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(SharePhoto sharePhoto) throws FacebookException {
            ShareContentValidation.validatePhotoForWebDialog(sharePhoto, this);
        }

        /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
        @Override // com.facebook.share.internal.ShareContentValidation.Validator
        public void validate(ShareVideoContent shareVideoContent) throws FacebookException {
            throw new FacebookException("Cannot share ShareVideoContent via web sharing dialogs");
        }
    }

    private static Validator getApiValidator() {
        if (ApiValidator == null) {
            ApiValidator = new ApiValidator();
        }
        return ApiValidator;
    }

    private static Validator getDefaultValidator() {
        if (DefaultValidator == null) {
            DefaultValidator = new Validator();
        }
        return DefaultValidator;
    }

    private static Validator getWebShareValidator() {
        if (WebShareValidator == null) {
            WebShareValidator = new WebShareValidator();
        }
        return WebShareValidator;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    private static void validate(ShareContent shareContent, Validator validator) throws FacebookException {
        if (shareContent == null) {
            throw new FacebookException("Must provide non-null content to share");
        }
        if (shareContent instanceof ShareLinkContent) {
            validator.validate((ShareLinkContent) shareContent);
            return;
        }
        if (shareContent instanceof SharePhotoContent) {
            validator.validate((SharePhotoContent) shareContent);
            return;
        }
        if (shareContent instanceof ShareVideoContent) {
            validator.validate((ShareVideoContent) shareContent);
            return;
        }
        if (shareContent instanceof ShareOpenGraphContent) {
            validator.validate((ShareOpenGraphContent) shareContent);
        } else if (shareContent instanceof ShareMediaContent) {
            validator.validate((ShareMediaContent) shareContent);
        } else if (shareContent instanceof ShareCameraEffectContent) {
            validator.validate((ShareCameraEffectContent) shareContent);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateCameraEffectContent(ShareCameraEffectContent shareCameraEffectContent, Validator validator) throws FacebookException {
        if (Utility.isNullOrEmpty(shareCameraEffectContent.getEffectId())) {
            throw new FacebookException("Must specify a non-empty effectId");
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateForApiShare(ShareContent shareContent) throws FacebookException {
        validate(shareContent, getApiValidator());
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateForMessage(ShareContent shareContent) throws FacebookException {
        validate(shareContent, getDefaultValidator());
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateForNativeShare(ShareContent shareContent) throws FacebookException {
        validate(shareContent, getDefaultValidator());
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateForWebShare(ShareContent shareContent) throws FacebookException {
        validate(shareContent, getWebShareValidator());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateLinkContent(ShareLinkContent shareLinkContent, Validator validator) throws FacebookException {
        Uri imageUrl = shareLinkContent.getImageUrl();
        if (imageUrl != null && !Utility.isWebUri(imageUrl)) {
            throw new FacebookException("Image Url must be an http:// or https:// url");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateMediaContent(ShareMediaContent shareMediaContent, Validator validator) throws FacebookException {
        List<ShareMedia> media = shareMediaContent.getMedia();
        if (media == null || media.isEmpty()) {
            throw new FacebookException("Must specify at least one medium in ShareMediaContent.");
        }
        if (media.size() > 6) {
            throw new FacebookException(String.format(Locale.ROOT, "Cannot add more than %d media.", 6));
        }
        Iterator<ShareMedia> it = media.iterator();
        while (it.hasNext()) {
            validator.validate(it.next());
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateMedium(ShareMedia shareMedia, Validator validator) throws FacebookException {
        if (shareMedia instanceof SharePhoto) {
            validator.validate((SharePhoto) shareMedia);
        } else {
            if (!(shareMedia instanceof ShareVideo)) {
                throw new FacebookException(String.format(Locale.ROOT, "Invalid media type: %s", shareMedia.getClass().getSimpleName()));
            }
            validator.validate((ShareVideo) shareMedia);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateOpenGraphAction(ShareOpenGraphAction shareOpenGraphAction, Validator validator) throws FacebookException {
        if (shareOpenGraphAction == null) {
            throw new FacebookException("Must specify a non-null ShareOpenGraphAction");
        }
        if (Utility.isNullOrEmpty(shareOpenGraphAction.getActionType())) {
            throw new FacebookException("ShareOpenGraphAction must have a non-empty actionType");
        }
        validator.validate(shareOpenGraphAction, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateOpenGraphContent(ShareOpenGraphContent shareOpenGraphContent, Validator validator) throws FacebookException {
        validator.validate(shareOpenGraphContent.getAction());
        String previewPropertyName = shareOpenGraphContent.getPreviewPropertyName();
        if (Utility.isNullOrEmpty(previewPropertyName)) {
            throw new FacebookException("Must specify a previewPropertyName.");
        }
        if (shareOpenGraphContent.getAction().get(previewPropertyName) != null) {
            return;
        }
        throw new FacebookException("Property \"" + previewPropertyName + "\" was not found on the action. The name of the preview property must match the name of an action property.");
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    private static void validateOpenGraphKey(String str, boolean z) throws FacebookException {
        if (z) {
            String[] strArrSplit = str.split(":");
            if (strArrSplit.length < 2) {
                throw new FacebookException("Open Graph keys must be namespaced: %s", new Object[]{str});
            }
            for (String str2 : strArrSplit) {
                if (str2.isEmpty()) {
                    throw new FacebookException("Invalid key found in Open Graph dictionary: %s", new Object[]{str});
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateOpenGraphObject(ShareOpenGraphObject shareOpenGraphObject, Validator validator) throws FacebookException {
        if (shareOpenGraphObject == null) {
            throw new FacebookException("Cannot share a null ShareOpenGraphObject");
        }
        validator.validate(shareOpenGraphObject, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateOpenGraphValueContainer(ShareOpenGraphValueContainer shareOpenGraphValueContainer, Validator validator, boolean z) throws FacebookException {
        for (String str : shareOpenGraphValueContainer.keySet()) {
            validateOpenGraphKey(str, z);
            Object obj = shareOpenGraphValueContainer.get(str);
            if (obj instanceof List) {
                for (Object obj2 : (List) obj) {
                    if (obj2 == null) {
                        throw new FacebookException("Cannot put null objects in Lists in ShareOpenGraphObjects and ShareOpenGraphActions");
                    }
                    validateOpenGraphValueContainerObject(obj2, validator);
                }
            } else {
                validateOpenGraphValueContainerObject(obj, validator);
            }
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    private static void validateOpenGraphValueContainerObject(Object obj, Validator validator) throws FacebookException {
        if (obj instanceof ShareOpenGraphObject) {
            validator.validate((ShareOpenGraphObject) obj);
        } else if (obj instanceof SharePhoto) {
            validator.validate((SharePhoto) obj);
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    private static void validatePhoto(SharePhoto sharePhoto) throws FacebookException {
        if (sharePhoto == null) {
            throw new FacebookException("Cannot share a null SharePhoto");
        }
        Bitmap bitmap = sharePhoto.getBitmap();
        Uri imageUrl = sharePhoto.getImageUrl();
        if (bitmap == null && imageUrl == null) {
            throw new FacebookException("SharePhoto does not have a Bitmap or ImageUrl specified");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validatePhotoContent(SharePhotoContent sharePhotoContent, Validator validator) throws FacebookException {
        List<SharePhoto> photos = sharePhotoContent.getPhotos();
        if (photos == null || photos.isEmpty()) {
            throw new FacebookException("Must specify at least one Photo in SharePhotoContent.");
        }
        if (photos.size() > 6) {
            throw new FacebookException(String.format(Locale.ROOT, "Cannot add more than %d photos.", 6));
        }
        Iterator<SharePhoto> it = photos.iterator();
        while (it.hasNext()) {
            validator.validate(it.next());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validatePhotoForApi(SharePhoto sharePhoto, Validator validator) throws FacebookException {
        validatePhoto(sharePhoto);
        Bitmap bitmap = sharePhoto.getBitmap();
        Uri imageUrl = sharePhoto.getImageUrl();
        if (bitmap == null && Utility.isWebUri(imageUrl) && !validator.isOpenGraphContent()) {
            throw new FacebookException("Cannot set the ImageUrl of a SharePhoto to the Uri of an image on the web when sharing SharePhotoContent");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validatePhotoForNativeDialog(SharePhoto sharePhoto, Validator validator) throws FacebookException {
        validatePhotoForApi(sharePhoto, validator);
        if (sharePhoto.getBitmap() == null && Utility.isWebUri(sharePhoto.getImageUrl())) {
            return;
        }
        Validate.hasContentProvider(FacebookSdk.getApplicationContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validatePhotoForWebDialog(SharePhoto sharePhoto, Validator validator) throws FacebookException {
        validatePhoto(sharePhoto);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateVideo(ShareVideo shareVideo, Validator validator) throws FacebookException {
        if (shareVideo == null) {
            throw new FacebookException("Cannot share a null ShareVideo");
        }
        Uri localUrl = shareVideo.getLocalUrl();
        if (localUrl == null) {
            throw new FacebookException("ShareVideo does not have a LocalUrl specified");
        }
        if (!Utility.isContentUri(localUrl) && !Utility.isFileUri(localUrl)) {
            throw new FacebookException("ShareVideo must reference a video that is on the device");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: Thrown type has an unknown type hierarchy: com.facebook.FacebookException */
    public static void validateVideoContent(ShareVideoContent shareVideoContent, Validator validator) throws FacebookException {
        validator.validate(shareVideoContent.getVideo());
        SharePhoto previewPhoto = shareVideoContent.getPreviewPhoto();
        if (previewPhoto != null) {
            validator.validate(previewPhoto);
        }
    }
}
