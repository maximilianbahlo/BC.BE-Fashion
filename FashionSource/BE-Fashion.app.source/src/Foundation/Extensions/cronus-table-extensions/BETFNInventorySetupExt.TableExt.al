/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407856 "BET FN Inventory Setup Ext" extends "Inventory Setup"
{
    fields
    {
        field(5079200; "BET FN Logo Position On Docs"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Logo Position on Documents';
            OptionCaption = 'No Logo,Left,Center,Right';
            OptionMembers = "No Logo",Left,Center,Right;
            ToolTip = 'Specifies the Logo Position on Documents.';
        }
        field(5079201; "BET FN Default Lot Nos."; Code[20])
        {
            Caption = 'Default Lot Nos.';
            ToolTip = 'Specifies the default lot numbers.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(5079202; "BET FN Use Of Master Data"; Enum "Use Of Master Data")
        {
            Caption = 'Use of Master Data';
            ToolTip = 'Specifies the default master data mode used to derive brand and related master data in Fashion processes.';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadWrite;
        }
    }
}
