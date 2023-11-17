/// <summary>
/// [nos]
/// Modules: 
/// </summary>
page 5079225 "BET FN NOS Correction Factor"
{
    // Fashion NOS

    ApplicationArea = All;
    Caption = 'NOS Correction Factor';
    PageType = List;
    SourceTable = "BET FN NOS Correction Factor";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Correction Factor"; Rec."Correction Factor")
                {
                    ToolTip = 'Specifies the Correction Factor.';
                }
                field("Division Description"; Rec."Division Description")
                {
                    ToolTip = 'Specifies the Division Description.';
                }
                field("Main Waregroup Decription"; Rec."Main Waregroup Decription")
                {
                    ToolTip = 'Specifies the Main Waregroup Decription.';
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ToolTip = 'Specifies the Item Category Description.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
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

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN NOS Correction Factor");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN NOS Correction Factor");
    end;
}

