/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079292 "BET FN Distribution Ln Ord Lt"
{
    AccessByPermission = tabledata "BET FN Distribution Hdr Sale" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Distribution Line Order List';
    PageType = List;
    SourceTable = "BET FN Distribution Line Sale";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Allocation Type"; Rec."Allocation Type")
                {
                }
                field("Distribution No."; Rec."Distribution No.")
                {
                }
                field("Line Type"; Rec."Line Type")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Ship directly"; Rec."Ship directly")
                {
                }
                field("Order Created"; Rec."Order Created")
                {
                }
                field("Order No."; Rec."Order No.")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Field 1"; Rec."Field 1")
                {
                }
                field("Field 2"; Rec."Field 2")
                {
                }
                field("Field 3"; Rec."Field 3")
                {
                }
                field("Field 4"; Rec."Field 4")
                {
                }
                field("Field 5"; Rec."Field 5")
                {
                }
                field("Field 6"; Rec."Field 6")
                {
                }
                field("Field 7"; Rec."Field 7")
                {
                }
                field("Field 8"; Rec."Field 8")
                {
                }
                field("Field 9"; Rec."Field 9")
                {
                }
                field("Field 10"; Rec."Field 10")
                {
                }
                field("Field 11"; Rec."Field 11")
                {
                }
                field("Field 12"; Rec."Field 12")
                {
                }
                field("Field 13"; Rec."Field 13")
                {
                }
                field("Field 14"; Rec."Field 14")
                {
                }
                field("Field 15"; Rec."Field 15")
                {
                }
                field("Field 16"; Rec."Field 16")
                {
                }
                field("Field 17"; Rec."Field 17")
                {
                }
                field("Field 18"; Rec."Field 18")
                {
                }
                field("Field 19"; Rec."Field 19")
                {
                }
                field("Field 20"; Rec."Field 20")
                {
                }
                field("Field 21"; Rec."Field 21")
                {
                }
                field("Field 22"; Rec."Field 22")
                {
                }
                field("Field 23"; Rec."Field 23")
                {
                }
                field("Field 24"; Rec."Field 24")
                {
                }
                field("Field 25"; Rec."Field 25")
                {
                }
                field("Field 26"; Rec."Field 26")
                {
                }
                field("Field 27"; Rec."Field 27")
                {
                }
                field("Field 28"; Rec."Field 28")
                {
                }
                field("Field 29"; Rec."Field 29")
                {
                }
                field("Field 30"; Rec."Field 30")
                {
                }
                field(Sorting; Rec.Sorting)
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

