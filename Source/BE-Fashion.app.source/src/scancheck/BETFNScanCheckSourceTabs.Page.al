/// <summary>
/// [scancheck]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [scancheck]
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
                field("Source Table No."; "Source Table No.")
                {
                    Tooltip = 'Specifies the value of the Source Table No. field.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field(SourceTable_G; SourceTable_G)
                {
                    Tooltip = 'Specifies the value of the source table field.';
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Scan Check Sum Item"; "Scan Check Sum Item")
                {
                    Tooltip = 'Specifies the value of the Sum Item field.';
                    ApplicationArea = All;
                }
                field("Scan Check Sum Item Colour"; "Scan Check Sum Item Colour")
                {
                    Tooltip = 'Specifies the value of the Sum Colour field.';
                    ApplicationArea = All;
                }
                field("Scan Check Sum Item Variant"; "Scan Check Sum Item Variant")
                {
                    Tooltip = 'Specifies the value of the Sum Item Variant field.';
                    ApplicationArea = All;
                }
                field("Default View"; "Default View")
                {
                    Tooltip = 'Specifies the value of the Default View field.';
                    ApplicationArea = All;
                }
                field("Allow unknown SKU"; "Allow unknown SKU")
                {
                    Tooltip = 'Specifies the value of the Allow unknown SKU field.';
                    ApplicationArea = All;
                }
                field("Allow complete confirmation"; "Allow complete confirmation")
                {
                    Tooltip = 'Specifies the value of the Allow complete confirmation field.';
                    ApplicationArea = All;
                }
                field("Create also for empty document"; "Create also for empty document")
                {
                    Tooltip = 'Specifies the value of the Create also for empty document field.';
                    ApplicationArea = All;
                }
                field("Allow to change Variant"; "Allow to change Variant")
                {
                    Tooltip = 'Specifies the value of the Allow to change Variant field.';
                    ApplicationArea = All;
                }
                field("Allow manual quantity input"; "Allow manual quantity input")
                {
                    Tooltip = 'Specifies the value of the Allow manual quantity input field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 1"; "Info Field No. 1")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 1"; "Info Field Name 1")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 2"; "Info Field No. 2")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 2"; "Info Field Name 2")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 3"; "Info Field No. 3")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 3"; "Info Field Name 3")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Info Field No. 4"; "Info Field No. 4")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                    // LookupPageID = "Fields";
                }
                field("Info Field Name 4"; "Info Field Name 4")
                {
                    Tooltip = 'Specifies the value of the information field.';
                    ApplicationArea = All;
                }
                field("Correction Journal Template"; "Correction Journal Template")
                {
                    Tooltip = 'Specifies the value of the Correction Journal Template field.';
                    ApplicationArea = All;
                }
                field("Correction Journal Batch"; "Correction Journal Batch")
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
        SetGlobals;
    end;

    var
        SourceTable_G: Text;

    local procedure SetGlobals()
    var
        ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
    begin
        SourceTable_G := ScanCheckMgt_LC.GetTableCaption("Source Table No.");
    end;
}

