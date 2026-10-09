/// <summary>
/// API page for item variants nested under an item.
/// </summary>
page 5581094 "BET FN Item Variant API"
{
    APIPublisher = 'beternafashion';
    APIGroup = 'fashion';
    APIVersion = 'v1.0';
    EntityName = 'itemVariant';
    EntitySetName = 'itemVariants';
    PageType = API;
    SourceTable = "Item Variant";
    ODataKeyFields = SystemId;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'Id';
                    Editable = false;
                }
                field(itemNumber; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(code; Rec.Code)
                {
                    Caption = 'Code';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(purchasingBlocked; Rec."Purchasing Blocked")
                {
                    Caption = 'Purchasing Blocked';
                }
                field(sizeRunCode; Rec."BET FN Size Run")
                {
                    Caption = 'Size Run Code';
                }
                field(sizeCode; Rec."BET FN Size")
                {
                    Caption = 'Size Code';
                }
                field(colourCode; Rec."BET FN Colour")
                {
                    Caption = 'Colour Code';
                }
                field(sequence; Rec."BET FN Sequence")
                {
                    Caption = 'Sequence';
                }
                field(lastModifiedDateTime; Rec.SystemModifiedAt)
                {
                    Caption = 'Last Modified Date Time';
                    Editable = false;
                }
            }
        }
    }
}