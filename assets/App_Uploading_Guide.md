# Google Play Store Upload Guide

This guide outlines the steps to publish _Bismillah Ki Fazeelat_ to the Google Play Store.

## Prerequisites

1. **Google Play Console Account**: $25 one-time fee.
2. **Prepared App Bundle (.aab)**: Generate this using `flutter build appbundle`.
3. **Assets**:
   - High-res Icon (512x512)
   - Feature Graphic (1024x500)
   - Screenshots (Phone, Tablet)
   - Privacy Policy URL

## Step-by-Step Upload Process

### 1. Create App in Console

1. Log in to [Google Play Console](https://play.google.com/console).
2. Click **Create app**.
3. Enter Details:
   - **App Name**: Bismillah Ki Fazeelat
   - **Default Language**: Urdu (or English)
   - **App or Game**: App
   - **Free or Paid**: Free
4. Accept declarations and click **Create app**.

### 2. Set up Store Listing

Navigate to **dashboard** and complete the "Set up your app" steps:

- **Privacy Policy**: Enter your hosted policy URL.
- **App Access**: select "All functionality is available without special access".
- **Ads**: Select "No, my app does not contain ads".
- **Content Rating**: Fill the questionnaire (Reference/Educational apps usually get 'Everyone').
- **Target Audience**: Select 13+ (or specific ages).
- **News Apps**: Select "No".
- **Data Safety**: Fill out the form. Since we use `url_launcher` and email, but don't collect data seamlessly, mark "No data collected" unless you implemented analytics.

### 3. Store Listing Assets

Go to **Main Store Listing**:

- **Short Description**: "Complete guide to virtues of Bismillah in Urdu."
- **Full Description**: (Copy from your detailed description doc).
- **Graphics**: Upload Icon, Feature Graphic, and Screenshots.

### 4. Release to Production

1. Go to **Production** in the left menu.
2. Click **Create new release**.
3. **App Bundles**: Upload the `app-release.aab` file.
4. **Release Name**: `1.0.1` (Automatic).
5. **Release Notes**:
   - "Initial Release"
   - "Added Dark Mode"
   - "New Content Added"
6. Click **Next**, review any warnings, and click **Start Rollout to Production**.

## Pros & Cons of Publishing

### Pros

- **Global Reach**: Billions of Android users.
- **Credibility**: Official presence enhances trust.
- **Updates**: Easy mechanism to push fixes and new content.

### Cons

- **Review Time**: Can take days (especially for new accounts).
- **Strict Policies**: Must adhere to strict content and metadata policies (avoid copyright issues).
- **Maintenance**: Required to keep up with Android SDK requirements (Target API level).

## Troubleshooting

- **Signing Error**: Ensure you used the correct `upload-keystore.jks` and passwords.
- **Bundle Exists**: You must increment `versionCode` in `pubspec.yaml` for every new upload.
