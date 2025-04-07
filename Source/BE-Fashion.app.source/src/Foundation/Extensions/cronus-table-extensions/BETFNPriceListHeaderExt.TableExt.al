/// <summary>
/// TableExtension BET FN Price List Header Ext (ID 5079210) extends Record Price List Header.
/// </summary>
tableextension 5079210 "BET FN Price List Header Ext" extends "Price List Header"
{
    fields
    {
        #region sourcefields
        field(5079359; "BET FN Source Type"; Enum "BET FN Price List Source Type")
        {
            Caption = 'Source Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the source of this price line.';
        }
        field(5079360; "BET FN Source No"; Code[20])
        {
            Caption = 'Source No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the source no. of this price line.';
            trigger OnLookup()
            var
                BETFNPriceListMgt: Codeunit "BET FN Price Calculation Mgt";
            begin
                BETFNPriceListMgt.LookupBETFNPriceListSourceType("BET FN Source Type", "Source ID");
            end;
        }
        field(5079361; "BET FN Source Line No"; Integer)
        {
            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
        }
        field(5079363; "BET FN Source ID"; Guid)
        {
            Caption = 'Source Id';
            DataClassification = CustomerContent;
        }
        #endregion sourcefields
    }
}
