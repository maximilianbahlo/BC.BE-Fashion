/// <summary>
/// [item-search]
/// Modules: 
/// </summary>
table 5407520 "BET FN Item Search"
{

    Caption = 'Item Search';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            NotBlank = true;
        }
        field(2; "No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the No. 2.';
        }
        field(4; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(5; Brand; Text[30])
        {
            Caption = 'Brand Code';
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand.';
        }
        field(6; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Code.';
        }
        field(7; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No.';
        }
        field(9; "Main Waregroup Code"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the Main Waregroup Code.';
        }
        field(10; "Division Code"; Code[10])
        {
            Caption = 'Division Code';
            TableRelation = "BET FN Division";
            ToolTip = 'Specifies the Division Code.';
        }
        field(11; "Season Code"; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Code.';
        }
        field(12; "Collection No."; Code[20])
        {
            Caption = 'Collection No.';
            TableRelation = "BET FN Collection Header";
            ToolTip = 'Specifies the Collection No..';
        }
        field(100; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(101; "Vendor Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Name.';
        }
        field(102; "Item Category Description"; Text[100])
        {

            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Category Description.';
        }
        field(103; "Brand Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Brand".Description where(Code = field(Brand)));
            Caption = 'Brand Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Brand Description.';
        }
        field(104; "Season Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Season".Description where(Code = field("Season Code")));
            Caption = 'Season Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Season Description.';
        }
        field(1045; "Collection Description"; Text[30])
        {
            CalcFormula = lookup("BET FN Collection Header".Description where("No." = field("Collection No.")));
            Caption = 'Collection Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Collection Description.';
        }
        field(1001; "Item No. Filter"; Code[50])
        {

            Caption = 'Item No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Item;
            ToolTip = 'Specifies the Item No. Filter.';
        }
        field(1002; "Item No. 2 Filter"; Code[50])
        {

            Caption = 'Item No. 2 Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Item No. 2 Filter.';
        }
        field(1004; "Vendor Item No. Filter"; Code[50])
        {

            Caption = 'Vendor Item No. Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Vendor Item No. Filter.';
        }
        field(1005; "Brand Filter"; Code[50])
        {

            Caption = 'Brand Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand Filter.';
        }
        field(1006; "Item Category Filter"; Code[50])
        {

            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category";
            ToolTip = 'Specifies the Item Category Filter.';
        }
        field(1007; "Vendor No. Filter"; Code[50])
        {

            Caption = 'Vendor No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Vendor;
            ToolTip = 'Specifies the Vendor No. Filter.';
        }
        field(1008; "Item Description Filter"; Text[100])
        {

            Caption = 'Item Description Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Item Description Filter.';
        }
        field(1009; "Location Filter"; Code[50])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Filter.';
        }
        field(1010; "Sales Price Filter"; Decimal)
        {

            Caption = 'Sales Price Filter';
            FieldClass = FlowFilter;
            ToolTip = 'Specifies the Sales Price Filter.';
        }
        field(1011; "Colour Filter"; Code[50])
        {

            Caption = 'Colour Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Colour";
            ToolTip = 'Specifies the Colour Filter.';
        }
        field(1012; "Size Run Filter"; Code[50])
        {

            Caption = 'Size Run Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run Filter.';
        }
        field(1013; "Size Filter"; Code[50])
        {

            Caption = 'Size Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Sizes Total";
            ToolTip = 'Specifies the Size Filter.';
        }
        field(1014; "Customer No. Filter"; Code[50])
        {

            Caption = 'Customer No. Filter';
            FieldClass = FlowFilter;
            TableRelation = Customer;
            ToolTip = 'Specifies the Customer No. Filter.';
        }
        field(1015; "Colour Season Filter"; Code[50])
        {

            Caption = 'Colour Season Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
        }
        field(1016; "Main Collection Filter"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
            ObsoleteTag = '28.1';
            Caption = 'Main Collection Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Collection Themes";
        }
        field(1017; "Main Waregroup Filter"; Code[50])
        {

            Caption = 'Main Waregroup Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Main Waregroup";
            ToolTip = 'Specifies the Main Waregroup Filter.';
        }
        field(1018; "Division Filter"; Code[50])
        {

            Caption = 'Division Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Division";
        }
        field(1020; "Purchase Order No. Filter"; Code[50])
        {

            Caption = 'Purchase Order No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Purchase Order No. Filter.';
        }
        field(1021; "Sales Order No. Filter"; Code[50])
        {
            Caption = 'Sales Order No. Filter';
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order));
            ToolTip = 'Specifies the Sales Order No. Filter.';
        }
        field(1022; "Season Code Filter"; Code[10])
        {

            Caption = 'Season Code Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season Code Filter.';
        }
        field(1023; "Collection No. Filter"; Code[20])
        {
            Caption = 'Collection No. Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Collection Header";
            ToolTip = 'Specifies the Collection No. Filter.';
        }
    }

    keys
    {
        key(Key1; "Item No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

