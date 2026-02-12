/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407865 "BET FN Pstd Whse Shpt Subp Ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        addafter("Shelf No.")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }

        addafter("Unit of Measure Code")
        {
            field("BET FN Unit Price"; Rec."BET FN Unit Price")
            {
                ApplicationArea = All;
            }
            field("BET FN Line Discount Pctg"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Bin Contents List")
        {
            action("BET FN Value Added Service")
            {
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;
                RunObject = page "BET FN Value Added Serv Ass Lt";
                RunPageLink = "Source Table" = const(7323),
                              "Source SystemId" = field(SystemId);
            }
        }
    }
}
