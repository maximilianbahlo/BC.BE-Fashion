/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079225 "BET FN NOS Correction Factor"
{
    AccessByPermission = tabledata "BET FN Replenishment Header" = R;
    ApplicationArea = All;
    Caption = 'NOS Correction Factor';
    PageType = List;
    SourceTable = "BET FN NOS Correction Factor";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Division; Rec.Division)
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Starting Date"; Rec."Starting Date")
                {
                }
                field("Ending Date"; Rec."Ending Date")
                {
                }
                field("Correction Factor"; Rec."Correction Factor")
                {
                }
                field("Division Description"; Rec."Division Description")
                {
                }
                field("Main Waregroup Decription"; Rec."Main Waregroup Decription")
                {
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Colour Description"; Rec."Colour Description")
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
    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"BET FN NOS Correction Factor");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN NOS Correction Factor");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN NOS Correction Factor");
    end;
}

