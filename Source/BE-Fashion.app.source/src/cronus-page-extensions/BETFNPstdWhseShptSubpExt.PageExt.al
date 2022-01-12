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
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter("Unit of Measure Code")
        {
            field("BET FN Unit Price"; Rec."BET FN Unit Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Price.';
            }
            field("BET FN Line Discount Pctg"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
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
                Tooltip = 'Value Added Services';
                Image = SelectItemSubstitution;
                RunObject = Page "BET FN Value Added Serv Ass Lt";
                RunPageLink = "Source Table" = const(7323),
                              "Source SystemId" = field(SystemId);
            }
        }
    }
}
