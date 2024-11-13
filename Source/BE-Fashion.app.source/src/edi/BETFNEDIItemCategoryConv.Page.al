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
    UsageCategory = Lists;
    ObsoleteState = Pending;
    ObsoleteReason = '#32422 replaced by page 5407629';
    ObsoleteTag = '25.0';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                    ToolTip = 'Specifies the internal Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Vendor Item Category Code"; Rec."Vendor Item Category Code")
                {
                    ToolTip = 'Specifies the Vendor Item Category Code.';
                }
                field("BTE Item Category Code"; Rec."BTE Item Category Code")
                {
                    ToolTip = 'Specifies the BTE Item Category Code.';
                }
                field("MODA Item Category Code"; Rec."MODA Item Category Code")
                {
                    ToolTip = 'Specifies the MODA Item Category Code.';
                }
                field("BTE Item Category Text"; Rec."BTE Item Category Text")
                {
                    ToolTip = 'Specifies the BTE Item Category Text.';
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}