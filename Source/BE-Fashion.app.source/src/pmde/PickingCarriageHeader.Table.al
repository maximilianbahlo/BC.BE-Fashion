/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407682 "Picking Carriage Header"
{
    // Da Barcodes vergeben werden, keine Nummernserie verwenden

    Caption = 'Picking Carriage Header';
    DrillDownPageID = "Picking Carriages";
    LookupPageID = "Picking Carriages";

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Picking,Picking Complete,Pack';
            OptionMembers = Open,Picking,"Picking Complete",Pack;
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;
            NotBlank = true;
            TableRelation = Location;
        }
        field(10; "Warehouse Activity Header Type"; Option)
        {
            Caption = 'Warehouse Activity Header Type';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Put-away,Pick,Movement,Invt. Put-away,Invt. Pick,Invt. Movement';
            OptionMembers = " ","Put-away",Pick,Movement,"Invt. Put-away","Invt. Pick","Invt. Movement";
        }
        field(11; "Warehouse Activity Header No."; Code[20])
        {
            Caption = 'Warehouse Activity Header No.';
            DataClassification = ToBeClassified;
            TableRelation = "Warehouse Activity Header"."No." WHERE(Type = FIELD("Warehouse Activity Header Type"));
        }
        field(50; "No. Of Container"; Integer)
        {
            CalcFormula = Count("Picking Carriage Line" WHERE("Document No." = FIELD("No.")));
            Caption = 'No. Of Container';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "No. Of Container in Used"; Integer)
        {
            CalcFormula = Count("Picking Carriage Line" WHERE("Document No." = FIELD("No."),
                                                               "Package Header exists" = CONST(true)));
            Caption = 'No. Of Container in Used';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Handover Pack User ID"; Code[50])
        {
            Caption = 'Handover Pack User ID';
            DataClassification = ToBeClassified;
        }
        field(101; "Handover Pack Date"; Date)
        {
            Caption = 'Handover Pack Date';
            DataClassification = ToBeClassified;
        }
        field(102; "Handover Pack Time"; Time)
        {
            Caption = 'Handover Pack Time';
            DataClassification = ToBeClassified;
        }
        field(103; "User-ID Picking"; Code[50])
        {
            Caption = 'User-ID Picking';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                UserManagement_LC: Codeunit "User Management";
            begin
            end;

            trigger OnValidate()
            var
                UserSelection_LC: Codeunit "User Selection";
            begin
                UserSelection_LC.ValidateUserName("User-ID Picking");
            end;
        }
        field(104; Type; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionCaption = 'Multi Order,One Item Order';
            OptionMembers = "Multi Order","One Item Order";

            trigger OnValidate()
            begin
                PickingCarriageFunctions_GC.CheckTypeOnPickingCarriage(Rec, xRec);
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField(Status, Status::Open);
        PickingCarriageFunctions_GC.DeletePickingCarriageLines(Rec);
    end;

    var
        PickingCarriageFunctions_GC: Codeunit "Picking Carriage Functions";
}

