/// <summary>
/// [production]
/// Modules: 
/// </summary>
table 5138664 "BET FN Prod BOM Mtx Buf"
{
    // BEDAV   LT  24.03.15 Field 505
    // BEDAV   USC 21.10.15 Anpassungen an neues Farbdatenmodell
    // beterna ROP 12.06.18 - #1141 Field 1021..1040

    Caption = 'Prod. BOM Matrix Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(2; "Ingredient No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient No.';
            TableRelation = Item;
        }
        field(3; "Ingredient Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Ingredient No."));
        }
        field(4; "Ingredient Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Ingredient Size Run"));
        }
        field(5; "Ingredient Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = field("Ingredient Colour"));
        }
        field(6; "Ingredient Unit of Measure"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Unit of Measure';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Ingredient No."));
        }
        field(7; "Prod. BOM No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM No.';
        }
        field(8; "Prod. BOM Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Prod. BOM Line No.';
        }
        field(10; "Model No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Model No.';
        }
        field(11; "Model Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
        }
        field(12; "Model Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Model Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Model No."));
        }
        field(13; "Ingredient Variant"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient Variant';
        }
        field(501; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Component,Size';
            OptionMembers = Component,Size;
        }
        field(502; "Entry No. Size"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No. Size';
        }
        field(503; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Ingredient No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(504; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Ingredient No."),
                                                                                "Colour Code" = field("Ingredient Colour")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(505; "Ingredient No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredient No. 2';
        }
        field(1001; "Field 1"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 1';
        }
        field(1002; "Field 2"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 2';
        }
        field(1003; "Field 3"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 3';
        }
        field(1004; "Field 4"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 4';
        }
        field(1005; "Field 5"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 5';
        }
        field(1006; "Field 6"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 6';
        }
        field(1007; "Field 7"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 7';
        }
        field(1008; "Field 8"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 8';
        }
        field(1009; "Field 9"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 9';
        }
        field(1010; "Field 10"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 10';
        }
        field(1011; "Field 11"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 11';
        }
        field(1012; "Field 12"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 12';
        }
        field(1013; "Field 13"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 13';
        }
        field(1014; "Field 14"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 14';
        }
        field(1015; "Field 15"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 15';
        }
        field(1016; "Field 16"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 16';
        }
        field(1017; "Field 17"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 17';
        }
        field(1018; "Field 18"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 18';
        }
        field(1019; "Field 19"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 19';
        }
        field(1020; "Field 20"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size 20';
        }
        field(1021; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            DataClassification = CustomerContent;
        }
        field(1022; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            DataClassification = CustomerContent;
        }
        field(1023; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            DataClassification = CustomerContent;
        }
        field(1024; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            DataClassification = CustomerContent;
        }
        field(1025; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            DataClassification = CustomerContent;
        }
        field(1026; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            DataClassification = CustomerContent;
        }
        field(1027; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            DataClassification = CustomerContent;
        }
        field(1028; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            DataClassification = CustomerContent;
        }
        field(1029; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            DataClassification = CustomerContent;
        }
        field(1030; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            DataClassification = CustomerContent;
        }
        field(1031; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            DataClassification = CustomerContent;
        }
        field(1032; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            DataClassification = CustomerContent;
        }
        field(1033; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            DataClassification = CustomerContent;
        }
        field(1034; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            DataClassification = CustomerContent;
        }
        field(1035; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            DataClassification = CustomerContent;
        }
        field(1036; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            DataClassification = CustomerContent;
        }
        field(1037; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            DataClassification = CustomerContent;
        }
        field(1038; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            DataClassification = CustomerContent;
        }
        field(1039; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            DataClassification = CustomerContent;
        }
        field(1040; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

