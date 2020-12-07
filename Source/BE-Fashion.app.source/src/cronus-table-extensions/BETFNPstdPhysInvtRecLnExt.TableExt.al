/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407682 "BET FN Pstd PhysInvtRec Ln Ext" extends "Pstd. Phys. Invt. Record Line"
{
    // Fashion KONSI
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 24.05.19 Upgrade BC140RTM

    fields
    {
        field(5079202; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = "BET FN EAN".Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;
        }
        field(5079221; "BET FN Created From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created from User';
            Description = 'FN';
        }
        field(5079222; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Description = 'FN';
            Editable = false;
        }
        field(5079223; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
            Description = 'FN';
        }
        field(5079224; "BET FN Loc Code Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079225; "BET FN Quantity Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079226; "BET FN EAN Code Phys Invt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079227; "BET FN Inventory Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Zone';
            Description = 'FN';
        }
        field(5079228; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD("BET FN Colour")));
            Caption = 'Colour Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Import Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Type';
            Description = 'FN';
            OptionCaption = ' ,Import File';
            OptionMembers = " ","Import File";
        }
        field(5079230; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN';
        }
        field(5079231; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN';
        }
        field(5079232; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN';
        }
        field(5079233; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN';
        }
        field(5079234; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN';
        }
        field(5079235; "BET FN No 2"; Code[20])
        {

            CalcFormula = Lookup(Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'No. 2';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }
}
