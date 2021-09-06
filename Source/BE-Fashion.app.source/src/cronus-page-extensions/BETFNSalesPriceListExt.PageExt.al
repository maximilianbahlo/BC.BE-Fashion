/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079264 "BET FN Sales Price List Ext" extends "Sales Price List"
{

    layout
    {
        addlast(General)
        {
            field("BET FN Source Type"; Rec."BET FN Source Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the source of this price line.';
                Editable = false;
                Visible = ShowBETFNSourceType;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the source no. of this price line.';
                Editable = false;
                Visible = ShowBETFNSourceType;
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
                ToolTip = 'Show the source document of the price line.';
                Visible = ShowBETFNSourceType;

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
