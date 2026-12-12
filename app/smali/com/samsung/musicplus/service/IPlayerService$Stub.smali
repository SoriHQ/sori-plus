.class public abstract Lcom/samsung/musicplus/service/IPlayerService$Stub;
.super Landroid/os/Binder;
.source "IPlayerService.java"

# interfaces
.implements Lcom/samsung/musicplus/service/IPlayerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/service/IPlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/musicplus/service/IPlayerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.samsung.musicplus.service.IPlayerService"

.field static final TRANSACTION_buffering:I = 0x14

.field static final TRANSACTION_duration:I = 0x12

.field static final TRANSACTION_enqueue:I = 0x8

.field static final TRANSACTION_getAlbumArt:I = 0x2b

.field static final TRANSACTION_getAlbumId:I = 0x29

.field static final TRANSACTION_getAlbumName:I = 0x28

.field static final TRANSACTION_getArtistName:I = 0x27

.field static final TRANSACTION_getAudioId:I = 0x20

.field static final TRANSACTION_getAudioSessionId:I = 0xa

.field static final TRANSACTION_getBitDepth:I = 0x24

.field static final TRANSACTION_getCurrentBaseUri:I = 0x2e

.field static final TRANSACTION_getCurrentPath:I = 0x21

.field static final TRANSACTION_getCurrentUri:I = 0x2d

.field static final TRANSACTION_getDeviceId:I = 0x2c

.field static final TRANSACTION_getGenre:I = 0x2a

.field static final TRANSACTION_getKeyWord:I = 0x1f

.field static final TRANSACTION_getListItemCount:I = 0x1c

.field static final TRANSACTION_getListPosition:I = 0x1d

.field static final TRANSACTION_getListType:I = 0x1e

.field static final TRANSACTION_getMediaType:I = 0x22

.field static final TRANSACTION_getMimeType:I = 0x23

.field static final TRANSACTION_getNextUri:I = 0x2f

.field static final TRANSACTION_getOrganizedQueue:I = 0x1b

.field static final TRANSACTION_getPlaySpeed:I = 0xc

.field static final TRANSACTION_getPreferencesFloat:I = 0x3a

.field static final TRANSACTION_getPrevUri:I = 0x30

.field static final TRANSACTION_getQueue:I = 0x1a

.field static final TRANSACTION_getRepeat:I = 0x31

.field static final TRANSACTION_getSamplingRate:I = 0x25

.field static final TRANSACTION_getShuffle:I = 0x32

.field static final TRANSACTION_getTitleName:I = 0x26

.field static final TRANSACTION_isAudioShockWarningEnabled:I = 0x3b

.field static final TRANSACTION_isBtConnected:I = 0x19

.field static final TRANSACTION_isConnectingWfd:I = 0x18

.field static final TRANSACTION_isLocalTrack:I = 0x15

.field static final TRANSACTION_isPlaying:I = 0x16

.field static final TRANSACTION_isPreparing:I = 0x17

.field static final TRANSACTION_moveQueueItem:I = 0x9

.field static final TRANSACTION_next:I = 0xf

.field static final TRANSACTION_openList:I = 0x1

.field static final TRANSACTION_pause:I = 0xe

.field static final TRANSACTION_play:I = 0xd

.field static final TRANSACTION_position:I = 0x13

.field static final TRANSACTION_prev:I = 0x10

.field static final TRANSACTION_removeTrack:I = 0x4

.field static final TRANSACTION_removeTracks:I = 0x5

.field static final TRANSACTION_removeTracksAudioIds:I = 0x7

.field static final TRANSACTION_removeTracksPosition:I = 0x6

.field static final TRANSACTION_reorderQueue:I = 0x3

.field static final TRANSACTION_savePreferencesBoolean:I = 0x38

.field static final TRANSACTION_savePreferencesFloat:I = 0x37

.field static final TRANSACTION_savePreferencesInt:I = 0x36

.field static final TRANSACTION_savePreferencesString:I = 0x39

.field static final TRANSACTION_seek:I = 0x11

.field static final TRANSACTION_setPlaySpeed:I = 0xb

.field static final TRANSACTION_setQueuePosition:I = 0x2

.field static final TRANSACTION_stopMusicPackage:I = 0x35

.field static final TRANSACTION_toggleRepeat:I = 0x33

.field static final TRANSACTION_toggleShuffle:I = 0x34


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 15
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 16
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/samsung/musicplus/service/IPlayerService;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .prologue
    .line 23
    if-nez p0, :cond_4

    .line 24
    const/4 v0, 0x0

    .line 30
    :goto_3
    return-object v0

    .line 26
    :cond_4
    const-string v1, "com.samsung.musicplus.service.IPlayerService"

    invoke-interface {p0, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 27
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_13

    instance-of v1, v0, Lcom/samsung/musicplus/service/IPlayerService;

    if-eqz v1, :cond_13

    .line 28
    check-cast v0, Lcom/samsung/musicplus/service/IPlayerService;

    goto :goto_3

    .line 30
    :cond_13
    new-instance v0, Lcom/samsung/musicplus/service/IPlayerService$Stub$Proxy;

    .end local v0    # "iin":Landroid/os/IInterface;
    invoke-direct {v0, p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    goto :goto_3
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .prologue
    .line 34
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/4 v10, 0x1

    .line 38
    sparse-switch p1, :sswitch_data_45c

    .line 567
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v10

    :goto_9
    return v10

    .line 42
    :sswitch_a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_9

    .line 47
    :sswitch_10
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 51
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 53
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v3

    .line 55
    .local v3, "_arg2":[J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 57
    .local v4, "_arg3":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_2c

    move v5, v10

    .local v5, "_arg4":Z
    :cond_2c
    move-object v0, p0

    .line 58
    invoke-virtual/range {v0 .. v5}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->openList(ILjava/lang/String;[JIZ)V

    .line 59
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_9

    .line 64
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":[J
    .end local v4    # "_arg3":I
    .end local v5    # "_arg4":Z
    :sswitch_34
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 68
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_4b

    move v2, v10

    .line 69
    .local v2, "_arg1":Z
    :goto_44
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->setQueuePosition(IZ)V

    .line 70
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_9

    .end local v2    # "_arg1":Z
    :cond_4b
    move v2, v5

    .line 68
    goto :goto_44

    .line 75
    .end local v1    # "_arg0":I
    :sswitch_4d
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 77
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 79
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 81
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v3

    .line 83
    .restart local v3    # "_arg2":[J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 84
    .restart local v4    # "_arg3":I
    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->reorderQueue(ILjava/lang/String;[JI)V

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_9

    .line 90
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":Ljava/lang/String;
    .end local v3    # "_arg2":[J
    .end local v4    # "_arg3":I
    :sswitch_69
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    .line 93
    .local v6, "_arg0":J
    invoke-virtual {p0, v6, v7}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->removeTrack(J)I

    move-result v8

    .line 94
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_9

    .line 100
    .end local v6    # "_arg0":J
    .end local v8    # "_result":I
    :sswitch_7d
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 104
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 105
    .local v2, "_arg1":I
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->removeTracks(II)I

    move-result v8

    .line 106
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 107
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 112
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    .end local v8    # "_result":I
    :sswitch_96
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 115
    .local v1, "_arg0":[I
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->removeTracksPosition([I)I

    move-result v8

    .line 116
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 122
    .end local v1    # "_arg0":[I
    .end local v8    # "_result":I
    :sswitch_ab
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p2}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v1

    .line 125
    .local v1, "_arg0":[J
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->removeTracksAudioIds([J)I

    move-result v8

    .line 126
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 132
    .end local v1    # "_arg0":[J
    .end local v8    # "_result":I
    :sswitch_c0
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v1

    .line 136
    .restart local v1    # "_arg0":[J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 137
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->enqueue([JI)V

    .line 138
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 143
    .end local v1    # "_arg0":[J
    .end local v2    # "_arg1":I
    :sswitch_d5
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 145
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 147
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 148
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->moveQueueItem(II)V

    .line 149
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 154
    .end local v1    # "_arg0":I
    .end local v2    # "_arg1":I
    :sswitch_ea
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getAudioSessionId()I

    move-result v8

    .line 156
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 157
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 162
    .end local v8    # "_result":I
    :sswitch_fb
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    .line 165
    .local v1, "_arg0":F
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->setPlaySpeed(F)V

    .line 166
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 171
    .end local v1    # "_arg0":F
    :sswitch_10c
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getPlaySpeed()F

    move-result v8

    .line 173
    .local v8, "_result":F
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 174
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeFloat(F)V

    goto/16 :goto_9

    .line 179
    .end local v8    # "_result":F
    :sswitch_11d
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->play()V

    .line 181
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 186
    :sswitch_12a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 187
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->pause()V

    .line 188
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 193
    :sswitch_137
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->next()V

    .line 195
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 200
    :sswitch_144
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_158

    move v1, v10

    .line 203
    .local v1, "_arg0":Z
    :goto_150
    invoke-virtual {p0, v1}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->prev(Z)V

    .line 204
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .end local v1    # "_arg0":Z
    :cond_158
    move v1, v5

    .line 202
    goto :goto_150

    .line 209
    :sswitch_15a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 211
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    .line 212
    .restart local v6    # "_arg0":J
    invoke-virtual {p0, v6, v7}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->seek(J)J

    move-result-wide v8

    .line 213
    .local v8, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 214
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 219
    .end local v6    # "_arg0":J
    .end local v8    # "_result":J
    :sswitch_16f
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->duration()J

    move-result-wide v8

    .line 221
    .restart local v8    # "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 222
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 227
    .end local v8    # "_result":J
    :sswitch_180
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->position()J

    move-result-wide v8

    .line 229
    .restart local v8    # "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 230
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 235
    .end local v8    # "_result":J
    :sswitch_191
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 236
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->buffering()I

    move-result v8

    .line 237
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 238
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 243
    .end local v8    # "_result":I
    :sswitch_1a2
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 244
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isLocalTrack()Z

    move-result v8

    .line 245
    .local v8, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 246
    if-eqz v8, :cond_1b1

    move v5, v10

    :cond_1b1
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 251
    .end local v8    # "_result":Z
    :sswitch_1b6
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 252
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isPlaying()Z

    move-result v8

    .line 253
    .restart local v8    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 254
    if-eqz v8, :cond_1c5

    move v5, v10

    :cond_1c5
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 259
    .end local v8    # "_result":Z
    :sswitch_1ca
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 260
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isPreparing()Z

    move-result v8

    .line 261
    .restart local v8    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 262
    if-eqz v8, :cond_1d9

    move v5, v10

    :cond_1d9
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 267
    .end local v8    # "_result":Z
    :sswitch_1de
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 268
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isConnectingWfd()Z

    move-result v8

    .line 269
    .restart local v8    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 270
    if-eqz v8, :cond_1ed

    move v5, v10

    :cond_1ed
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 275
    .end local v8    # "_result":Z
    :sswitch_1f2
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 276
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isBtConnected()Z

    move-result v8

    .line 277
    .restart local v8    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 278
    if-eqz v8, :cond_201

    move v5, v10

    :cond_201
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 283
    .end local v8    # "_result":Z
    :sswitch_206
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 284
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getQueue()[J

    move-result-object v8

    .line 285
    .local v8, "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 286
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeLongArray([J)V

    goto/16 :goto_9

    .line 291
    .end local v8    # "_result":[J
    :sswitch_217
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 292
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getOrganizedQueue()[J

    move-result-object v8

    .line 293
    .restart local v8    # "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 294
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeLongArray([J)V

    goto/16 :goto_9

    .line 299
    .end local v8    # "_result":[J
    :sswitch_228
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 300
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getListItemCount()I

    move-result v8

    .line 301
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 302
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 307
    .end local v8    # "_result":I
    :sswitch_239
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 308
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getListPosition()I

    move-result v8

    .line 309
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 310
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 315
    .end local v8    # "_result":I
    :sswitch_24a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 316
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getListType()I

    move-result v8

    .line 317
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 318
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 323
    .end local v8    # "_result":I
    :sswitch_25b
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 324
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getKeyWord()Ljava/lang/String;

    move-result-object v8

    .line 325
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 326
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 331
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_26c
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 332
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getAudioId()J

    move-result-wide v8

    .line 333
    .local v8, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 334
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 339
    .end local v8    # "_result":J
    :sswitch_27d
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 340
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getCurrentPath()Ljava/lang/String;

    move-result-object v8

    .line 341
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 342
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 347
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_28e
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 348
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getMediaType()I

    move-result v8

    .line 349
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 350
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 355
    .end local v8    # "_result":I
    :sswitch_29f
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 356
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getMimeType()Ljava/lang/String;

    move-result-object v8

    .line 357
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 358
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 363
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_2b0
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 364
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getBitDepth()I

    move-result v8

    .line 365
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 366
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 371
    .end local v8    # "_result":I
    :sswitch_2c1
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 372
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getSamplingRate()I

    move-result v8

    .line 373
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 374
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 379
    .end local v8    # "_result":I
    :sswitch_2d2
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 380
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getTitleName()Ljava/lang/String;

    move-result-object v8

    .line 381
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 382
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 387
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_2e3
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 388
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getArtistName()Ljava/lang/String;

    move-result-object v8

    .line 389
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 390
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 395
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_2f4
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getAlbumName()Ljava/lang/String;

    move-result-object v8

    .line 397
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 398
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 403
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_305
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 404
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getAlbumId()J

    move-result-wide v8

    .line 405
    .local v8, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 406
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 411
    .end local v8    # "_result":J
    :sswitch_316
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 412
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getGenre()Ljava/lang/String;

    move-result-object v8

    .line 413
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 414
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 419
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_327
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 420
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getAlbumArt()Ljava/lang/String;

    move-result-object v8

    .line 421
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 422
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 427
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_338
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 428
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getDeviceId()J

    move-result-wide v8

    .line 429
    .local v8, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 430
    invoke-virtual {p3, v8, v9}, Landroid/os/Parcel;->writeLong(J)V

    goto/16 :goto_9

    .line 435
    .end local v8    # "_result":J
    :sswitch_349
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 436
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getCurrentUri()Ljava/lang/String;

    move-result-object v8

    .line 437
    .local v8, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 438
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 443
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_35a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 444
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getCurrentBaseUri()Ljava/lang/String;

    move-result-object v8

    .line 445
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 446
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 451
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_36b
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 452
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getNextUri()Ljava/lang/String;

    move-result-object v8

    .line 453
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 454
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 459
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_37c
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 460
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getPrevUri()Ljava/lang/String;

    move-result-object v8

    .line 461
    .restart local v8    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 462
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto/16 :goto_9

    .line 467
    .end local v8    # "_result":Ljava/lang/String;
    :sswitch_38d
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 468
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getRepeat()I

    move-result v8

    .line 469
    .local v8, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 470
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 475
    .end local v8    # "_result":I
    :sswitch_39e
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 476
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getShuffle()I

    move-result v8

    .line 477
    .restart local v8    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 478
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 483
    .end local v8    # "_result":I
    :sswitch_3af
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 484
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->toggleRepeat()V

    .line 485
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 490
    :sswitch_3bc
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 491
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->toggleShuffle()V

    .line 492
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 497
    :sswitch_3c9
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 498
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->stopMusicPackage()V

    .line 499
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 504
    :sswitch_3d6
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 506
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 508
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 509
    .restart local v2    # "_arg1":I
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->savePreferencesInt(Ljava/lang/String;I)V

    .line 510
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 515
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    :sswitch_3eb
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 517
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 519
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    .line 520
    .local v2, "_arg1":F
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->savePreferencesFloat(Ljava/lang/String;F)V

    .line 521
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 526
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":F
    :sswitch_400
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 528
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 530
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_418

    move v2, v10

    .line 531
    .local v2, "_arg1":Z
    :goto_410
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->savePreferencesBoolean(Ljava/lang/String;Z)V

    .line 532
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .end local v2    # "_arg1":Z
    :cond_418
    move v2, v5

    .line 530
    goto :goto_410

    .line 537
    .end local v1    # "_arg0":Ljava/lang/String;
    :sswitch_41a
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 539
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 541
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 542
    .local v2, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->savePreferencesString(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_9

    .line 548
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Ljava/lang/String;
    :sswitch_42f
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 550
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 552
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    .line 553
    .local v2, "_arg1":F
    invoke-virtual {p0, v1, v2}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->getPreferencesFloat(Ljava/lang/String;F)F

    move-result v8

    .line 554
    .local v8, "_result":F
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 555
    invoke-virtual {p3, v8}, Landroid/os/Parcel;->writeFloat(F)V

    goto/16 :goto_9

    .line 560
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":F
    .end local v8    # "_result":F
    :sswitch_448
    const-string v0, "com.samsung.musicplus.service.IPlayerService"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 561
    invoke-virtual {p0}, Lcom/samsung/musicplus/service/IPlayerService$Stub;->isAudioShockWarningEnabled()Z

    move-result v8

    .line 562
    .local v8, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 563
    if-eqz v8, :cond_457

    move v5, v10

    :cond_457
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    goto/16 :goto_9

    .line 38
    :sswitch_data_45c
    .sparse-switch
        0x1 -> :sswitch_10
        0x2 -> :sswitch_34
        0x3 -> :sswitch_4d
        0x4 -> :sswitch_69
        0x5 -> :sswitch_7d
        0x6 -> :sswitch_96
        0x7 -> :sswitch_ab
        0x8 -> :sswitch_c0
        0x9 -> :sswitch_d5
        0xa -> :sswitch_ea
        0xb -> :sswitch_fb
        0xc -> :sswitch_10c
        0xd -> :sswitch_11d
        0xe -> :sswitch_12a
        0xf -> :sswitch_137
        0x10 -> :sswitch_144
        0x11 -> :sswitch_15a
        0x12 -> :sswitch_16f
        0x13 -> :sswitch_180
        0x14 -> :sswitch_191
        0x15 -> :sswitch_1a2
        0x16 -> :sswitch_1b6
        0x17 -> :sswitch_1ca
        0x18 -> :sswitch_1de
        0x19 -> :sswitch_1f2
        0x1a -> :sswitch_206
        0x1b -> :sswitch_217
        0x1c -> :sswitch_228
        0x1d -> :sswitch_239
        0x1e -> :sswitch_24a
        0x1f -> :sswitch_25b
        0x20 -> :sswitch_26c
        0x21 -> :sswitch_27d
        0x22 -> :sswitch_28e
        0x23 -> :sswitch_29f
        0x24 -> :sswitch_2b0
        0x25 -> :sswitch_2c1
        0x26 -> :sswitch_2d2
        0x27 -> :sswitch_2e3
        0x28 -> :sswitch_2f4
        0x29 -> :sswitch_305
        0x2a -> :sswitch_316
        0x2b -> :sswitch_327
        0x2c -> :sswitch_338
        0x2d -> :sswitch_349
        0x2e -> :sswitch_35a
        0x2f -> :sswitch_36b
        0x30 -> :sswitch_37c
        0x31 -> :sswitch_38d
        0x32 -> :sswitch_39e
        0x33 -> :sswitch_3af
        0x34 -> :sswitch_3bc
        0x35 -> :sswitch_3c9
        0x36 -> :sswitch_3d6
        0x37 -> :sswitch_3eb
        0x38 -> :sswitch_400
        0x39 -> :sswitch_41a
        0x3a -> :sswitch_42f
        0x3b -> :sswitch_448
        0x5f4e5446 -> :sswitch_a
    .end sparse-switch
.end method
