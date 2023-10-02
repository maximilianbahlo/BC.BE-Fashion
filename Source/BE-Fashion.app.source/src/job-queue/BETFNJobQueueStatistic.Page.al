/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
page 5407553 "BET FN Job Queue Statistic"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#27632 - Job Queue Statistic will be removed.';
    ObsoleteTag = '22.5';

    // BEDAV CLI 29.08.16 Fkt. FieldLookUp auskommentiert -> TODO nach Merge 2017

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Job Queue Statistic';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Job Queue Statistic";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                FreezeColumn = "Company Name";
                field("Company Name"; Rec."Company Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company Name.';
                }
                field("Entry Count 1"; Rec."Entry Count 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(1, 1);
                    Visible = Vis1_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(1, 1);
                    end;
                }
                field("Error Count 1"; Rec."Error Count 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(1, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis1_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(1, 2);
                    end;
                }
                field("Started 1"; Rec."Started 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(1, 3);
                    Visible = Vis1_G;
                }
                field("Entry Count 2"; Rec."Entry Count 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(2, 1);
                    Visible = Vis2_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(2, 1);
                    end;
                }
                field("Error Count 2"; Rec."Error Count 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(2, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis2_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(2, 2);
                    end;
                }
                field("Started 2"; Rec."Started 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(2, 3);
                    Visible = Vis2_G;
                }
                field("Entry Count 3"; Rec."Entry Count 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(3, 1);
                    Visible = Vis3_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(3, 1);
                    end;
                }
                field("Error Count 3"; Rec."Error Count 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(3, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis3_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(3, 2);
                    end;
                }
                field("Started 3"; Rec."Started 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(3, 3);
                    Visible = Vis3_G;
                }
                field("Entry Count 4"; Rec."Entry Count 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(4, 1);
                    Visible = Vis4_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(4, 1);
                    end;
                }
                field("Error Count 4"; Rec."Error Count 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(4, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis4_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(4, 2);
                    end;
                }
                field("Started 4"; Rec."Started 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(4, 3);
                    Visible = Vis4_G;
                }
                field("Entry Count 5"; Rec."Entry Count 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(5, 1);
                    Visible = Vis5_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(5, 1);
                    end;
                }
                field("Error Count 5"; Rec."Error Count 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(5, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis5_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(5, 2);
                    end;
                }
                field("Started 5"; Rec."Started 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(5, 3);
                    Visible = Vis5_G;
                }
                field("Entry Count 6"; Rec."Entry Count 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(6, 1);
                    Visible = Vis6_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(6, 1);
                    end;
                }
                field("Error Count 6"; Rec."Error Count 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(6, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis6_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(6, 2);
                    end;
                }
                field("Started 6"; Rec."Started 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(6, 3);
                    Visible = Vis6_G;
                }
                field("Entry Count 7"; Rec."Entry Count 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(7, 1);
                    Visible = Vis7_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(7, 1);
                    end;
                }
                field("Error Count 7"; Rec."Error Count 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(7, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis7_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(7, 2);
                    end;
                }
                field("Started 7"; Rec."Started 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(7, 3);
                    Visible = Vis7_G;
                }
                field("Entry Count 8"; Rec."Entry Count 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(8, 1);
                    Visible = Vis8_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(8, 1);
                    end;
                }
                field("Error Count 8"; Rec."Error Count 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(8, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis8_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(8, 2);
                    end;
                }
                field("Started 8"; Rec."Started 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(8, 3);
                    Visible = Vis8_G;
                }
                field("Entry Count 9"; Rec."Entry Count 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(9, 1);
                    Visible = Vis9_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(9, 1);
                    end;
                }
                field("Error Count 9"; Rec."Error Count 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(9, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis9_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(9, 2);
                    end;
                }
                field("Started 9"; Rec."Started 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(9, 3);
                    Visible = Vis9_G;
                }
                field("Entry Count 10"; Rec."Entry Count 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(10, 1);
                    Visible = Vis10_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(10, 1);
                    end;
                }
                field("Error Count 10"; Rec."Error Count 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(10, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis10_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(10, 2);
                    end;
                }
                field("Started 10"; Rec."Started 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(10, 3);
                    Visible = Vis10_G;
                }
                field("Entry Count 11"; Rec."Entry Count 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(11, 1);
                    Visible = Vis11_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(11, 1);
                    end;
                }
                field("Error Count 11"; Rec."Error Count 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(111, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis11_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(11, 2);
                    end;
                }
                field("Started 11"; Rec."Started 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(11, 3);
                    Visible = Vis11_G;
                }
                field("Entry Count 12"; Rec."Entry Count 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(12, 1);
                    Visible = Vis12_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(12, 1);
                    end;
                }
                field("Error Count 12"; Rec."Error Count 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(12, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis12_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(12, 2);
                    end;
                }
                field("Started 12"; Rec."Started 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(12, 3);
                    Visible = Vis12_G;
                }
                field("Entry Count 13"; Rec."Entry Count 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(13, 1);
                    Visible = Vis13_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(13, 1);
                    end;
                }
                field("Error Count 13"; Rec."Error Count 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(13, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis13_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(13, 2);
                    end;
                }
                field("Started 13"; Rec."Started 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(13, 3);
                    Visible = Vis13_G;
                }
                field("Entry Count 14"; Rec."Entry Count 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(14, 1);
                    Visible = Vis14_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(14, 1);
                    end;
                }
                field("Error Count 14"; Rec."Error Count 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(14, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis14_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(14, 2);
                    end;
                }
                field("Started 14"; Rec."Started 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(14, 4);
                    Visible = Vis14_G;
                }
                field("Entry Count 15"; Rec."Entry Count 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(15, 1);
                    Visible = Vis15_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(15, 1);
                    end;
                }
                field("Error Count 15"; Rec."Error Count 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(15, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis15_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(15, 2);
                    end;
                }
                field("Started 15"; Rec."Started 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(15, 3);
                    Visible = Vis15_G;
                }
                field("Entry Count 16"; Rec."Entry Count 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(16, 1);
                    Visible = Vis16_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(16, 1);
                    end;
                }
                field("Error Count 16"; Rec."Error Count 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(16, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis16_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(16, 2);
                    end;
                }
                field("Started 16"; Rec."Started 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(16, 3);
                    Visible = Vis16_G;
                }
                field("Entry Count 17"; Rec."Entry Count 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(17, 1);
                    Visible = Vis17_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(17, 1);
                    end;
                }
                field("Error Count 17"; Rec."Error Count 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(17, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis17_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(17, 2);
                    end;
                }
                field("Started 17"; Rec."Started 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(17, 3);
                    Visible = Vis17_G;
                }
                field("Entry Count 18"; Rec."Entry Count 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(18, 1);
                    Visible = Vis18_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(18, 1);
                    end;
                }
                field("Error Count 18"; Rec."Error Count 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(18, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis18_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(18, 2);
                    end;
                }
                field("Started 18"; Rec."Started 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(18, 3);
                    Visible = Vis18_G;
                }
                field("Entry Count 19"; Rec."Entry Count 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(19, 1);
                    Visible = Vis19_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(19, 1);
                    end;
                }
                field("Error Count 19"; Rec."Error Count 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(19, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis19_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(19, 2);
                    end;
                }
                field("Started 19"; Rec."Started 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(19, 3);
                    Visible = Vis19_G;
                }
                field("Entry Count 20"; Rec."Entry Count 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of entries of the job queue.';
                    CaptionClass = GetCaption(20, 1);
                    Visible = Vis20_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(20, 1);
                    end;
                }
                field("Error Count 20"; Rec."Error Count 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of errors of the job queue.';
                    CaptionClass = GetCaption(20, 2);
                    Style = Unfavorable;
                    StyleExpr = true;
                    Visible = Vis20_G;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        FieldLookUp(20, 2);
                    end;
                }
                field("Started 20"; Rec."Started 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the job queue was started.';
                    CaptionClass = GetCaption(20, 3);
                    Visible = Vis20_G;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Update statistics")
            {
                ApplicationArea = All;
                Caption = 'Update statistics';
                Tooltip = 'Update statistics';
                Image = UpdateXML;

                trigger OnAction()
                begin
                    UpdateRec();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Update statistics_Promoted"; "Update statistics")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetVisible();
    end;

    trigger OnOpenPage()
    begin
        if not Initialised_G then
            UpdateRec();
    end;

    var
        TempJobQueueStatisticFieldNo_GTT: Record "BET FN Job Queue Stats Fld No" temporary;
        Initialised_G: Boolean;
        Vis1_G: Boolean;
        Vis2_G: Boolean;
        Vis3_G: Boolean;
        Vis4_G: Boolean;
        Vis5_G: Boolean;
        Vis6_G: Boolean;
        Vis7_G: Boolean;
        Vis8_G: Boolean;
        Vis9_G: Boolean;
        Vis10_G: Boolean;
        Vis11_G: Boolean;
        Vis12_G: Boolean;
        Vis13_G: Boolean;
        Vis14_G: Boolean;
        Vis15_G: Boolean;
        Vis16_G: Boolean;
        Vis17_G: Boolean;
        Vis18_G: Boolean;
        Vis19_G: Boolean;
        Vis20_G: Boolean;

    local procedure GetCaption(FieldNo_P: Integer; Dimension_P: Integer) return: Text
    var
        ReadyTxt: Label 'Ready';
        ErrorTxt: Label 'Error';
        StartedTxt: Label 'Started';
    begin
        TempJobQueueStatisticFieldNo_GTT.Reset();
        TempJobQueueStatisticFieldNo_GTT.SetCurrentKey("Field No.");
        TempJobQueueStatisticFieldNo_GTT.SetRange("Field No.", FieldNo_P);
        if TempJobQueueStatisticFieldNo_GTT.IsEmpty() then
            exit;
        TempJobQueueStatisticFieldNo_GTT.FindFirst();
        case Dimension_P of
            1:
                return := TempJobQueueStatisticFieldNo_GTT."Queue Code" + ' - ' + ReadyTxt;
            2:
                return := TempJobQueueStatisticFieldNo_GTT."Queue Code" + ' - ' + ErrorTxt;
            3:
                return := TempJobQueueStatisticFieldNo_GTT."Queue Code" + ' - ' + StartedTxt;
        end;
    end;

    local procedure SetVisible()
    begin
        Vis1_G := FieldNoUsed(1);
        Vis2_G := FieldNoUsed(2);
        Vis3_G := FieldNoUsed(3);
        Vis4_G := FieldNoUsed(4);
        Vis5_G := FieldNoUsed(5);
        Vis6_G := FieldNoUsed(6);
        Vis7_G := FieldNoUsed(7);
        Vis8_G := FieldNoUsed(8);
        Vis9_G := FieldNoUsed(9);
        Vis10_G := FieldNoUsed(10);
        Vis11_G := FieldNoUsed(11);
        Vis12_G := FieldNoUsed(12);
        Vis13_G := FieldNoUsed(13);
        Vis14_G := FieldNoUsed(14);
        Vis15_G := FieldNoUsed(15);
        Vis16_G := FieldNoUsed(16);
        Vis17_G := FieldNoUsed(17);
        Vis18_G := FieldNoUsed(18);
        Vis19_G := FieldNoUsed(19);
        Vis20_G := FieldNoUsed(20);
    end;

    local procedure FieldNoUsed(FieldNo_P: Integer): Boolean
    begin
        TempJobQueueStatisticFieldNo_GTT.Reset();
        TempJobQueueStatisticFieldNo_GTT.SetCurrentKey("Field No.");
        TempJobQueueStatisticFieldNo_GTT.SetRange("Field No.", FieldNo_P);
        exit(not TempJobQueueStatisticFieldNo_GTT.IsEmpty());
    end;

    procedure SetRec(var JobQueueStatistic_PTT: Record "BET FN Job Queue Statistic" temporary; var JobQueueStatisticFieldNo_PTT: Record "BET FN Job Queue Stats Fld No" temporary)
    begin
        TempJobQueueStatisticFieldNo_GTT.DeleteAll();
        if JobQueueStatisticFieldNo_PTT.FindSet() then
            repeat
                TempJobQueueStatisticFieldNo_GTT.Init();
                TempJobQueueStatisticFieldNo_GTT := JobQueueStatisticFieldNo_PTT;
                TempJobQueueStatisticFieldNo_GTT.Insert();
            until JobQueueStatisticFieldNo_PTT.Next() = 0;

        Rec.DeleteAll();
        if JobQueueStatistic_PTT.FindSet() then
            repeat
                Rec.Init();
                Rec := JobQueueStatistic_PTT;
                Rec.Insert();
            until JobQueueStatistic_PTT.Next() = 0;
        Initialised_G := true;
    end;

    procedure UpdateRec()
    var
        JobQueueStatistic_LT: Record "BET FN Job Queue Statistic";
    begin
        JobQueueStatistic_LT.GetJobQueueStatistic(Rec, TempJobQueueStatisticFieldNo_GTT);
        Initialised_G := true;
    end;

    local procedure FieldLookUp(FieldNo_P: Integer; Dimension_P: Integer)
    var
    // JobQueueEntry_LT: Record "Job Queue Entry";
    // JobQueueEntriesChangecompan_LP: Page "Job Queue Entries Changecompan";
    begin
        //BEDAV CLI 29.08.16 ...
        /*
        JobQueueStatisticFieldNo_GTT.Reset();
        JobQueueStatisticFieldNo_GTT.SetCurrentKey("Field No.");
        JobQueueStatisticFieldNo_GTT.SetRange("Field No.",FieldNo_P);
        if JobQueueStatisticFieldNo_GTT.IsEmpty() then
          exit;
        JobQueueStatisticFieldNo_GTT.FindFirst();
        JobQueue_LT.ChangeCompany("Company Name");
        if not JobQueue_LT.Get(JobQueueStatisticFieldNo_GTT."Queue Code") then
          exit;
        JobQueueEntry_LT.ChangeCompany("Company Name");
        if JobQueue_LT."Job Queue Category Filter" <> '' then
          JobQueueEntry_LT.SetFilter("Job Queue Category Code",JobQueue_LT."Job Queue Category Filter");
        case Dimension_P of
          1 : JobQueueEntry_LT.SetRange(Status,JobQueueEntry_LT.Status::Ready);
          2 : JobQueueEntry_LT.SetRange(Status,JobQueueEntry_LT.Status::Error);
        end;
        JobQueueEntriesChangecompan_LP.SetCompany("Company Name");
        JobQueueEntriesChangecompan_LP.SetRec(JobQueueEntry_LT);
        JobQueueEntriesChangecompan_LP.Run();
        */
        //... BEDAV CLI 29.08.16

    end;
}

