namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

page 5594143 "NOS Size Key List"
{
    AccessByPermission = tabledata "BET FN Planning Setup" = r;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "NOS Size Key Header";
    Caption = 'NOS Size Key List';
    CardPageId = "NOS Size Key Card";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                }
            }
        }
    }
}
