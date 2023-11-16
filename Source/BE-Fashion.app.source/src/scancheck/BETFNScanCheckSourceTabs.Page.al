/// <summary>
/// 
/// Modules: [scancheck] [pmde]
/// </summary>
page 5407684 "BET FN Scan Check Source Tabs"
{
    Caption = 'Scan Check Source Tables';
    PageType = List;
    SourceTable = "BET FN Scan Check Source Table";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table No."; Rec."Source Table No.")
                {
                    Tooltip = 'Specifies the value of the Source Table No. field.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(SourceTable_G; SourceTable_G)
                {
                    Caption = 'Source Table';
                    Tooltip = 'Specifies the value of the source table field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Scan Check Sum Item"; Rec."Scan Check Sum Item")
                {
                    Caption = 'Scan Check Sum Item';
                    Tooltip = 'Specifies the value of the Sum Item field.';
                    ApplicationArea = All;
                }
                field("Scan Check Sum Item Colour"; Rec."Scan Check Sum Item Colour")
                {
                    Caption = 'Scan Check Sum Item Colour';
                    Tooltip = 'Specifies the value of the Sum Colour field.';
                    ApplicationArea = All;
                }
                field("Scan Check Sum Item Variant"; Rec."Scan Check Sum Item Variant")
                {
                    Caption = 'Scan Check Sum Item Variant';
                    Tooltip = 'Specifies the value of the Sum Item Variant field.';
                    ApplicationArea = All;
                }
                field("Default View"; Rec."Default View")
                {
                    Caption = 'Default View';
                    Tooltip = 'Specifies the value of the Default View field.';
                    ApplicationArea = All;
                }
                field("Allow unknown SKU"; Rec."Allow unknown SKU")
                {
                    Caption = 'Allow unknown SKU';
                    Tooltip = 'Specifies the value of the Allow unknown SKU field.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckForDocument()
                    end;
                }
                field("Allow complete confirmation"; Rec."Allow complete confirmation")
                {
                    Caption = 'Allow complete confirmation';
                    Tooltip = 'Specifies the value of the Allow complete confirmation field.';
                    ApplicationArea = All;
                }
                field("Create also for empty document"; Rec."Create also for empty document")
                {
                    Caption = 'Create also for empty document';
                    Tooltip = 'Specifies the value of the Create also for empty document field.';
                    ApplicationArea = All;
                }
                field("Allow to change Variant"; Rec."Allow to change Variant")
                {
                    Caption = 'Allow to change Variant';
                    Tooltip = 'Specifies the value of the Allow to change Variant field.';
                    ApplicationArea = All;
                }
                field("Allow manual quantity input"; Rec."Allow manual quantity input")
                {
                    Caption = 'Allow manual quantity input';
                    Tooltip = 'Specifies the value of the Allow manual quantity input field.';
                    ApplicationArea = All;
                }
                field("Allow Overship"; Rec."Allow Overship")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if overshipping should be allowed.';

                    trigger OnValidate()
                    begin
                        CheckForDocument()
                    end;
                }
                field("Print after Posting"; Rec."Auto. Print after Posting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the posted lines from the source document will be printed automatically.';
                }
                field("Info Field No. 1"; Rec."Info Field No. 1")
                {
                    Caption = 'Info Field No. 1';
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 1"; Rec."Info Field Name 1")
                {
                    Caption = 'Info Field Name 1';
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 2"; Rec."Info Field No. 2")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 2"; Rec."Info Field Name 2")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 3"; Rec."Info Field No. 3")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 3"; Rec."Info Field Name 3")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 4"; Rec."Info Field No. 4")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 4"; Rec."Info Field Name 4")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Correction Journal Template"; Rec."Correction Journal Template")
                {
                    Tooltip = 'Specifies the value of the Correction Journal Template field.';
                    ApplicationArea = All;
                }
                field("Correction Journal Batch"; Rec."Correction Journal Batch")
                {
                    Tooltip = 'Specifies the value of the Correction Journal Batch field.';
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        SetGlobals();
    end;

    trigger OnOpenPage()
    begin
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
                Database::"Purchase Header":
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