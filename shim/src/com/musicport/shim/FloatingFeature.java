package com.musicport.shim;

/** Stand-in for com.samsung.android.feature.FloatingFeature: every Samsung feature flag is off. */
public final class FloatingFeature {
    private static final FloatingFeature INSTANCE = new FloatingFeature();
    public static FloatingFeature getInstance() { return INSTANCE; }
    public boolean getEnableStatus(String tag) { return false; }
}
