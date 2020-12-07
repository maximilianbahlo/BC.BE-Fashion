/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079443 "BET FN EDI Item Category Conv"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 gelöscht

    ApplicationArea = All;
    Caption = 'EDI Item Category Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Item Category Conv";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; "Vendor No. internal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the internal Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Item Category Code"; "Vendor Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item Category Code.';
                }
                field("BTE Item Category Code"; "BTE Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the BTE Item Category Code.';
                }
                field("MODA Item Category Code"; "MODA Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the MODA Item Category Code.';
                }
                field("BTE Item Category Text"; "BTE Item Category Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the BTE Item Category Text.';
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

