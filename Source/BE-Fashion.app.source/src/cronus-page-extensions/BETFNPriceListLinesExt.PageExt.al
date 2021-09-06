/// <summary>
/// [cronus-page-extensions]
/// Modules: [price-calculation]
/// </summary>
pageextension 5079259 "BET FN Price List Lines Ext" extends "Price List Lines"
{

    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour Code";
            Rec."BET FN Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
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

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        modify("Minimum Quantity")
        {
            Visible = false;
        }

        addafter("Unit Price")
        {
            field("BET FN Suggested Retail Price"; Rec."BET FN Suggested Retail Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Suggested Retail Price.';
            }
        }

        addlast("Control1")
        {
            // field("BET FN Price List Code"; Rec."BET FN Price List Code")
            // {
            //     ApplicationArea = All;
            //     Tooltip = 'Specifies the Price List Code.';
            //     Editable = false;
            // }
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the source of this price line.';
                Editable = false;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the source no. of this price line.';
                Editable = false;
            }
        }

    }

    actions
    {
        addfirst(Processing)
        {
            action("BET FN Show Source Document")
            {
                AccessByPermission = TableData "Sales Price Access" = R;
                ApplicationArea = Basic, Suite;
                Caption = 'Open Source Document';
                Image = Price;
                Visible = ShowBETFNSourceType;
                ToolTip = 'Show the source document of the price line.';

                trigger OnAction()
                var
                    BETFNPriceListMgt: Codeunit "BET FN Price Calculation Mgt";
                begin
                    BETFNPriceListMgt.LookupBETFNPriceListSourceType(Rec."BET FN Source Type", Rec."BET FN Source ID");
                end;

            }
        }
    }

    var
        ShowBETFNSourceType: Boolean;

    trigger OnAfterGetCurrRecord()
    begin
        SetShowBETFNSourceType();
    end;

    trigger OnAfterGetRecord()
    begin
        SetShowBETFNSourceType();
    end;

    local procedure SetShowBETFNSourceType()
    begin
        If Rec."BET FN Source Type" <> Rec."BET FN Source Type"::" " then
            ShowBETFNSourceType := true
        else
            ShowBETFNSourceType := false;
    end;

}