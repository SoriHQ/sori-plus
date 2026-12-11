package com.musicport.shim;

/** Stand-in for com.sec.android.app.CscFeature (carrier customisation): everything off / 0. */
public final class CscFeature {
    private static final CscFeature INSTANCE = new CscFeature();
    public static CscFeature getInstance() { return INSTANCE; }
    public boolean getEnableStatus(String tag) { return false; }
    public int getInteger(String tag) { return 0; }
}
