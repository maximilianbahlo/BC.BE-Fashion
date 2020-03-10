tableextension 5407682 "Pstd. Phys. Invt. Rec Line Ext" extends "Pstd. Phys. Invt. Record Line"
{
    // Fashion KONSI
    // 
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 24.05.19 Upgrade BC140RTM

    fields
    {
        field(5079202; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            Description = 'FN, beterna USC 01.03.18 Code10 => Code20';
            TableRelation = "Item Category";
        }
        field(5079204; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079207; Size; Code[10])
        {
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079215; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("Item No."));
        }
        field(5079217; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            Editable = false;
            TableRelation = "Statistic Colour";
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = EAN.Code WHERE("Item No." = FIELD("Item No."));
            ValidateTableRelation = false;
        }
        field(5079221; "Created from User"; Code[50])
        {
            Caption = 'Created from User';
            Description = 'FN';
        }
        field(5079222; "Has Error"; Boolean)
        {
            Caption = 'Has Error';
            Description = 'FN';
            Editable = false;
        }
        field(5079223; "Error Text"; Text[250])
        {
            Caption = 'Fehlertext';
            Description = 'FN';
        }
        field(5079224; "Loc. Code (Phys. Invt. File)"; Code[10])
        {
            Caption = 'Location Code';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079225; "Quantity (Phys. Invt. File)"; Code[10])
        {
            Caption = 'Quantity (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079226; "EAN-Code (Phys. Invt. File)"; Code[30])
        {
            Caption = 'EAN-Code (Phys. Invt. File)';
            Description = 'FN';
        }
        field(5079227; "Inventory Zone"; Code[10])
        {
            Caption = 'Inventory Zone';
            Description = 'FN';
        }
        field(5079228; "Colour Description"; Text[50])
        {
            CalcFormula = Lookup ("Colours Assigned"."Colour Description" WHERE("Item No." = FIELD("Item No."),
                                                                                "Colour Code" = FIELD(Colour)));
            Caption = 'Colour Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "Import Type"; Option)
        {
            Caption = 'Import Type';
            Description = 'FN';
            OptionCaption = ' ,Import File';
            OptionMembers = " ","Import File";
        }
        field(5079230; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'FN';
        }
        field(5079231; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Description = 'FN';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(5079232; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'FN';
        }
        field(5079233; "Source Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Line No.';
            Description = 'FN';
        }
        field(5079234; "Source Subline No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Subline No.';
            Description = 'FN';
        }
        field(5079235; "No. 2"; Code[20])
        {
            CalcFormula = Lookup (Item."No. 2" WHERE("No." = FIELD("Item No.")));
            Caption = 'No. 2';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
    }
}
