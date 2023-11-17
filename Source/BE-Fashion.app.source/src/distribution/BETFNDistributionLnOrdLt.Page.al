/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079292 "BET FN Distribution Ln Ord Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Line Order List';
    PageType = List;
    SourceTable = "BET FN Distribution Line Sale";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ToolTip = 'Specifies the Allocation Type.';
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                    ToolTip = 'Specifies the Distribution No.';
                }
                field("Line Type"; Rec."Line Type")
                {
                    ToolTip = 'Specifies the Line Type.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Ship directly"; Rec."Ship directly")
                {
                    ToolTip = 'Specifies the Ship directly.';
                }
                field("Order Created"; Rec."Order Created")
                {
                    ToolTip = 'Specifies the Order Created.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field("Field 1"; Rec."Field 1")
                {
                    ToolTip = 'Specifies the Field 1.';
                }
                field("Field 2"; Rec."Field 2")
                {
                    ToolTip = 'Specifies the Field 2.';
                }
                field("Field 3"; Rec."Field 3")
                {
                    ToolTip = 'Specifies the Field 3.';
                }
                field("Field 4"; Rec."Field 4")
                {
                    ToolTip = 'Specifies the Field 4.';
                }
                field("Field 5"; Rec."Field 5")
                {
                    ToolTip = 'Specifies the Field 5.';
                }
                field("Field 6"; Rec."Field 6")
                {
                    ToolTip = 'Specifies the Field 6.';
                }
                field("Field 7"; Rec."Field 7")
                {
                    ToolTip = 'Specifies the Field 7.';
                }
                field("Field 8"; Rec."Field 8")
                {
                    ToolTip = 'Specifies the Field 8.';
                }
                field("Field 9"; Rec."Field 9")
                {
                    ToolTip = 'Specifies the Field 9.';
                }
                field("Field 10"; Rec."Field 10")
                {
                    ToolTip = 'Specifies the Field 10.';
                }
                field("Field 11"; Rec."Field 11")
                {
                    ToolTip = 'Specifies the Field 11.';
                }
                field("Field 12"; Rec."Field 12")
                {
                    ToolTip = 'Specifies the Field 12.';
                }
                field("Field 13"; Rec."Field 13")
                {
                    ToolTip = 'Specifies the Field 13.';
                }
                field("Field 14"; Rec."Field 14")
                {
                    ToolTip = 'Specifies the Field 14.';
                }
                field("Field 15"; Rec."Field 15")
                {
                    ToolTip = 'Specifies the Field 15.';
                }
                field("Field 16"; Rec."Field 16")
                {
                    ToolTip = 'Specifies the Field 16.';
                }
                field("Field 17"; Rec."Field 17")
                {
                    ToolTip = 'Specifies the Field 17.';
                }
                field("Field 18"; Rec."Field 18")
                {
                    ToolTip = 'Specifies the Field 18.';
                }
                field("Field 19"; Rec."Field 19")
                {
                    ToolTip = 'Specifies the Field 19.';
                }
                field("Field 20"; Rec."Field 20")
                {
                    ToolTip = 'Specifies the Field 20.';
                }
                field("Field 21"; Rec."Field 21")
                {
                    ToolTip = 'Specifies the Field 21.';
                }
                field("Field 22"; Rec."Field 22")
                {
                    ToolTip = 'Specifies the Field 22.';
                }
                field("Field 23"; Rec."Field 23")
                {
                    ToolTip = 'Specifies the Field 23.';
                }
                field("Field 24"; Rec."Field 24")
                {
                    ToolTip = 'Specifies the Field 24.';
                }
                field("Field 25"; Rec."Field 25")
                {
                    ToolTip = 'Specifies the Field 25.';
                }
                field("Field 26"; Rec."Field 26")
                {
                    ToolTip = 'Specifies the Field 26.';
                }
                field("Field 27"; Rec."Field 27")
                {
                    ToolTip = 'Specifies the Field 27.';
                }
                field("Field 28"; Rec."Field 28")
                {
                    ToolTip = 'Specifies the Field 28.';
                }
                field("Field 29"; Rec."Field 29")
                {
                    ToolTip = 'Specifies the Field 29.';
                }
                field("Field 30"; Rec."Field 30")
                {
                    ToolTip = 'Specifies the Field 30.';
                }
                field(Sorting; Rec.Sorting)
                {
                    ToolTip = 'Specifies the Sorting.';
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

