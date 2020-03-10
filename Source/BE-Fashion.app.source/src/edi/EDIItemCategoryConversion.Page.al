page 5079443 "EDI Item Category Conversion"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 gelöscht

    Caption = 'EDI Item Category Conversion';
    PageType = List;
    SourceTable = "EDI Item Category Conversion";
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
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Item Category Code"; "Vendor Item Category Code")
                {
                }
                field("BTE Item Category Code"; "BTE Item Category Code")
                {
                }
                field("MODA Item Category Code"; "MODA Item Category Code")
                {
                }
                field("BTE Item Category Text"; "BTE Item Category Text")
                {
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
            }
        }
        area(factboxes)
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

