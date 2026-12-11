package com.musicport.shim;

/** Stand-in for Samsung's android.media.RemoteControlClient$OnCommandSetListener (never invoked). */
public interface RemoteControlClient_OnCommandSetListener {
    void onCommandSet(int command, int value);
}
