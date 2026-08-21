/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407629 "BET FN EDI Item Category Con"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'EDI Item Category Conversion';
    PageType = List;
    SourceTable = "BET FN EDI Item Category Con";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No. internal"; Rec."Vendor No. internal")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Vendor Item Category Code"; Rec."Vendor Item Category Code")
                {
                }
                field("BTE Item Category Code"; Rec."BTE Item Category Code")
                {
                }
                field("MODA Item Category Code"; Rec."MODA Item Category Code")
                {
                }
                field("BTE Item Category Text"; Rec."BTE Item Category Text")
                {
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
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