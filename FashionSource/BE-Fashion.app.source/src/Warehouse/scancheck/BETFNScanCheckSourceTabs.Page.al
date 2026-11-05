/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407684 "BET FN Scan Check Source Tabs"
{
    AccessByPermission = tabledata "BET FN Scan Check Header" = r;
    Caption = 'Scan Check Source Tables';
    PageType = List;
    SourceTable = "BET FN Scan Check Source Table";
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Source Table No."; Rec."Source Table No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(SourceTable_G; SourceTable_G)
                {
                    Caption = 'Source Table';
                    ToolTip = 'Specifies the value of the source table field.';
                    Editable = false;
                }
                field("Scan Check Sum Item"; Rec."Scan Check Sum Item")
                {
                    Caption = 'Scan Check Sum Item';
                }
                field("Scan Check Sum Item Colour"; Rec."Scan Check Sum Item Colour")
                {
                    Caption = 'Scan Check Sum Item Colour';
                }
                field("Scan Check Sum Item Variant"; Rec."Scan Check Sum Item Variant")
                {
                    Caption = 'Scan Check Sum Item Variant';
                }
                field("Default View"; Rec."Default View")
                {
                    Caption = 'Default View';
                }
                field("Allow unknown SKU"; Rec."Allow unknown SKU")
                {
                    Caption = 'Allow unknown SKU';
                    trigger OnValidate()
                    begin
                        CheckForDocument()
                    end;
                }
                field("Allow complete confirmation"; Rec."Allow complete confirmation")
                {
                    Caption = 'Allow complete confirmation';
                }
                field("Create also for empty document"; Rec."Create also for empty document")
                {
                    Caption = 'Create also for empty document';
                }
                field("Allow to change Variant"; Rec."Allow to change Variant")
                {
                    Caption = 'Allow to change Variant';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#50744 Pending removal - Unused field (will be removed in [31.0])';
                    ObsoleteTag = '29.0';
                }
                field("Allow manual quantity input"; Rec."Allow manual quantity input")
                {
                    Caption = 'Allow manual quantity input';
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    trigger OnValidate()
                    begin
                        CheckForDocument()
                    end;
                }
                field("Print after Posting"; Rec."Auto. Print after Posting")
                {
                }
                field("Info Field No. 1"; Rec."Info Field No. 1")
                {
                    Caption = 'Info Field No. 1';
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 1"; Rec."Info Field Name 1")
                {
                    Caption = 'Info Field Name 1';
                }
                field("Info Field No. 2"; Rec."Info Field No. 2")
                {
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 2"; Rec."Info Field Name 2")
                {
                }
                field("Info Field No. 3"; Rec."Info Field No. 3")
                {
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 3"; Rec."Info Field Name 3")
                {
                }
                field("Info Field No. 4"; Rec."Info Field No. 4")
                {
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 4"; Rec."Info Field Name 4")
                {
                }
                field("Correction Journal Template"; Rec."Correction Journal Template")
                {
                }
                field("Correction Journal Batch"; Rec."Correction Journal Batch")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get(0) then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        SetGlobals();
    end;


    var
        SourceTable_G: Text;

    local procedure SetGlobals()
    var
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
    begin
        SourceTable_G := ScanCheckMgt_LC.GetTableCaption(Rec."Source Table No.");
    end;

    local procedure CheckForDocument()
    var
        IsHandled: Boolean;
        OvershipNotAllowedErr: Label 'For the Source Table %1 is no Overshippment possible!', Comment = '%1="Source Table"';
        UnknownSKUNotAllowedErr: Label 'Unknown SKU is not allowed for the source table %1.', Comment = '%1="Source Table"';
    begin
        OnBeforeCheckForDocument(Rec, IsHandled);
        if IsHandled then
            exit;

        if Rec."Allow Overship" then
            case Rec."Source Table No." of
                Database::"Purchase Header", Database::"Warehouse Receipt Header":
                    ;
                else
                    Error(OvershipNotAllowedErr, SourceTable_G)
            end;

        if (Rec."Allow unknown SKU" = Rec."Allow unknown SKU"::Yes) or (Rec."Allow unknown SKU" = Rec."Allow unknown SKU"::OptionalYes) then
            case Rec."Source Table No." of
                Database::"Warehouse Receipt Header":
                    Error(UnknownSKUNotAllowedErr, SourceTable_G);
            end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckForDocument(var BETFNScanCheckSourceTable: Record "BET FN Scan Check Source Table"; var IsHandled: Boolean)
    begin
    end;
}