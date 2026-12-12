.class Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;
.super Ljava/lang/Object;
.source "PlayerSettingFragment.java"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/musicplus/settings/PlayerSettingFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;


# direct methods
.method constructor <init>(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)V
    .registers 2

    .prologue
    .line 279
    iput-object p1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeSet(Landroid/widget/TimePicker;II)V
    .registers 8
    .param p1, "arg0"    # Landroid/widget/TimePicker;
    .param p2, "hour"    # I
    .param p3, "minute"    # I

    .prologue
    .line 283
    if-nez p2, :cond_51

    if-nez p3, :cond_51

    .line 284
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$100(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/preference/ListPreference;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 285
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$302(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I

    move-result v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$202(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I

    .line 286
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    const-string v1, "0"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$400(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)V

    .line 292
    :goto_2a
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$500(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "music_auto_off_custom_hour"

    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$200(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$600(Lcom/samsung/musicplus/settings/PlayerSettingFragment;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 293
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    iget-object v1, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$500(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "music_auto_off_custom_min"

    iget-object v3, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$300(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$600(Lcom/samsung/musicplus/settings/PlayerSettingFragment;Landroid/content/SharedPreferences;Ljava/lang/String;I)V

    .line 294
    return-void

    .line 288
    :cond_51
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v0}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$100(Lcom/samsung/musicplus/settings/PlayerSettingFragment;)Landroid/preference/ListPreference;

    move-result-object v0

    const-string v1, "-999"

    invoke-virtual {v0, v1}, Landroid/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 289
    invoke-virtual {p0, p2, p3}, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->updateCuAutoOffTime(II)V

    goto :goto_2a
.end method

.method updateCuAutoOffTime(II)V
    .registers 6
    .param p1, "hour"    # I
    .param p2, "minute"    # I

    .prologue
    .line 297
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v0, p1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$202(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I

    .line 298
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    invoke-static {v0, p2}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$302(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)I

    .line 299
    iget-object v0, p0, Lcom/samsung/musicplus/settings/PlayerSettingFragment$2;->this$0:Lcom/samsung/musicplus/settings/PlayerSettingFragment;

    const v1, 0x36ee80

    mul-int/2addr v1, p1

    const v2, 0xea60

    mul-int/2addr v2, p2

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/samsung/musicplus/settings/PlayerSettingFragment;->access$400(Lcom/samsung/musicplus/settings/PlayerSettingFragment;I)V

    .line 300
    return-void
.end method
