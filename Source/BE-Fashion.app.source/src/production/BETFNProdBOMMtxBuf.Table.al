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
            Caption = 'Entry No.';
        }
        field(2; "Ingredient No."; Code[20])
        {
            Caption = 'Ingredient No.';
            TableRelation = Item;
            ToolTip = 'Specifies the value of the Ingredient No. field.';
        }
        field(3; "Ingredient Size Run"; Code[10])
        {
            Caption = 'Ingredient Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Ingredient No."));
            ToolTip = 'Specifies the value of the Ingredient Size Run field.';
        }
        field(4; "Ingredient Size"; Code[10])
        {
            Caption = 'Ingredient Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Ingredient Size Run"));
            ToolTip = 'Specifies the value of the Ingredient Size field.';
        }
        field(5; "Ingredient Colour"; Code[35])
        {
            Caption = 'Ingredient Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Ingredient Colour"));
            ToolTip = 'Specifies the value of the Ingredient Colour field.';
        }
        field(6; "Ingredient Unit of Measure"; Code[10])
        {
            Caption = 'Ingredient Unit of Measure';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Ingredient No."));
            ToolTip = 'Specifies the value of the Ingredient Unit of Measure field.';
        }
        field(7; "Prod. BOM No."; Code[20])
        {
            Caption = 'Prod. BOM No.';
        }
        field(8; "Prod. BOM Line No."; Integer)
        {
            Caption = 'Prod. BOM Line No.';
        }
        field(10; "Model No."; Code[20])
        {
            Caption = 'Model No.';
        }
        field(11; "Model Colour"; Code[35])
        {
            Caption = 'Model Colour';
            Description = 'BEDAV USC 21.10.15 Code10 => Code35';
        }
        field(12; "Model Size Run"; Code[10])
        {
            Caption = 'Model Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Model No."));
        }
        field(13; "Ingredient Variant"; Code[10])
        {
            Caption = 'Ingredient Variant';
        }
        field(501; "Line Type"; Option)
        {
            Caption = 'Line Type';
            Editable = false;
            OptionCaption = 'Component,Size';
            OptionMembers = Component,Size;
            ToolTip = 'Specifies the value of the Line Type field.';
        }
        field(502; "Entry No. Size"; Integer)
        {
            Caption = 'Entry No. Size';
        }
        field(503; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Ingredient No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Item Description field.';
        }
        field(504; "Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Ingredient No."),
                                                                                "Colour Code" = field("Ingredient Colour")));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 21.10.15 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Colour Description field.';
        }
        field(505; "Ingredient No. 2"; Code[20])
        {
            Caption = 'Ingredient No. 2';
            ToolTip = 'Specifies the value of the Ingredient No. 2 field.';
        }
        field(1001; "Field 1"; Code[10])
        {
            Caption = 'Size 1';
            ToolTip = 'Specifies the value of the Field 1.';
        }
        field(1002; "Field 2"; Code[10])
        {
            Caption = 'Size 2';
            ToolTip = 'Specifies the value of the Field 2.';
        }
        field(1003; "Field 3"; Code[10])
        {
            Caption = 'Size 3';
            ToolTip = 'Specifies the value of the Field 3.';
        }
        field(1004; "Field 4"; Code[10])
        {
            Caption = 'Size 4';
            ToolTip = 'Specifies the value of the Field 4.';
        }
        field(1005; "Field 5"; Code[10])
        {
            Caption = 'Size 5';
            ToolTip = 'Specifies the value of the Field 5.';
        }
        field(1006; "Field 6"; Code[10])
        {
            Caption = 'Size 6';
            ToolTip = 'Specifies the value of the Field 6.';
        }
        field(1007; "Field 7"; Code[10])
        {
            Caption = 'Size 7';
            ToolTip = 'Specifies the value of the Field 7.';
        }
        field(1008; "Field 8"; Code[10])
        {
            Caption = 'Size 8';
            ToolTip = 'Specifies the value of the Field 8.';
        }
        field(1009; "Field 9"; Code[10])
        {
            Caption = 'Size 9';
            ToolTip = 'Specifies the value of the Field 9.';
        }
        field(1010; "Field 10"; Code[10])
        {
            Caption = 'Size 10';
            ToolTip = 'Specifies the value of the Field 10.';
        }
        field(1011; "Field 11"; Code[10])
        {
            Caption = 'Size 11';
            ToolTip = 'Specifies the value of the Field 11.';
        }
        field(1012; "Field 12"; Code[10])
        {
            Caption = 'Size 12';
            ToolTip = 'Specifies the value of the Field 12.';
        }
        field(1013; "Field 13"; Code[10])
        {
            Caption = 'Size 13';
            ToolTip = 'Specifies the value of the Field 13.';
        }
        field(1014; "Field 14"; Code[10])
        {
            Caption = 'Size 14';
            ToolTip = 'Specifies the value of the Field 14.';
        }
        field(1015; "Field 15"; Code[10])
        {
            Caption = 'Size 15';
            ToolTip = 'Specifies the value of the Field 15.';
        }
        field(1016; "Field 16"; Code[10])
        {
            Caption = 'Size 16';
            ToolTip = 'Specifies the value of the Field 16.';
        }
        field(1017; "Field 17"; Code[10])
        {
            Caption = 'Size 17';
            ToolTip = 'Specifies the value of the Field 17.';
        }
        field(1018; "Field 18"; Code[10])
        {
            Caption = 'Size 18';
            ToolTip = 'Specifies the value of the Field 18.';
        }
        field(1019; "Field 19"; Code[10])
        {
            Caption = 'Size 19';
            ToolTip = 'Specifies the value of the Field 19.';
        }
        field(1020; "Field 20"; Code[10])
        {
            Caption = 'Size 20';
            ToolTip = 'Specifies the value of the Field 20.';
        }
        field(1021; "Field 21"; Code[10])
        {

            Caption = 'Size 21';
            ToolTip = 'Specifies the value of the Field 21.';
        }
        field(1022; "Field 22"; Code[10])
        {

            Caption = 'Size 22';
            ToolTip = 'Specifies the value of the Field 22.';
        }
        field(1023; "Field 23"; Code[10])
        {

            Caption = 'Size 23';
            ToolTip = 'Specifies the value of the Field 23.';
        }
        field(1024; "Field 24"; Code[10])
        {

            Caption = 'Size 24';
            ToolTip = 'Specifies the value of the Field 24.';
        }
        field(1025; "Field 25"; Code[10])
        {

            Caption = 'Size 25';
            ToolTip = 'Specifies the value of the Field 25.';
        }
        field(1026; "Field 26"; Code[10])
        {

            Caption = 'Size 26';
            ToolTip = 'Specifies the value of the Field 26.';
        }
        field(1027; "Field 27"; Code[10])
        {

            Caption = 'Size 27';
            ToolTip = 'Specifies the value of the Field 27.';
        }
        field(1028; "Field 28"; Code[10])
        {

            Caption = 'Size 28';
            ToolTip = 'Specifies the value of the Field 28.';
        }
        field(1029; "Field 29"; Code[10])
        {

            Caption = 'Size 29';
            ToolTip = 'Specifies the value of the Field 29.';
        }
        field(1030; "Field 30"; Code[10])
        {

            Caption = 'Size 30';
            ToolTip = 'Specifies the value of the Field 30.';
        }
        field(1031; "Field 31"; Code[10])
        {

            Caption = 'Size 31';
            ToolTip = 'Specifies the value of the Field 31.';
        }
        field(1032; "Field 32"; Code[10])
        {

            Caption = 'Size 32';
            ToolTip = 'Specifies the value of the Field 32.';
        }
        field(1033; "Field 33"; Code[10])
        {

            Caption = 'Size 33';
            ToolTip = 'Specifies the value of the Field 33.';
        }
        field(1034; "Field 34"; Code[10])
        {

            Caption = 'Size 34';
            ToolTip = 'Specifies the value of the Field 34.';
        }
        field(1035; "Field 35"; Code[10])
        {

            Caption = 'Size 35';
            ToolTip = 'Specifies the value of the Field 35.';
        }
        field(1036; "Field 36"; Code[10])
        {

            Caption = 'Size 36';
            ToolTip = 'Specifies the value of the Field 36.';
        }
        field(1037; "Field 37"; Code[10])
        {

            Caption = 'Size 37';
            ToolTip = 'Specifies the value of the Field 37.';
        }
        field(1038; "Field 38"; Code[10])
        {

            Caption = 'Size 38';
            ToolTip = 'Specifies the value of the Field 38.';
        }
        field(1039; "Field 39"; Code[10])
        {

            Caption = 'Size 39';
            ToolTip = 'Specifies the value of the Field 39.';
        }
        field(1040; "Field 40"; Code[10])
        {

            Caption = 'Size 40';
            ToolTip = 'Specifies the value of the Field 40.';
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

