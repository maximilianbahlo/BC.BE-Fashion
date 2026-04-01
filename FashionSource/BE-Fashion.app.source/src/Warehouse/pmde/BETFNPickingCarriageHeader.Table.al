/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407682 "BET FN Picking Carriage Header"
{
    // Da Barcodes vergeben werden, keine Nummernserie verwenden

    Caption = 'Picking Carriage Header';
    DrillDownPageId = "BET FN Picking Carriages";
    LookupPageId = "BET FN Picking Carriages";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'No.';
            NotBlank = true;
            ToolTip = 'Specifies then Document No for this Document.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description for this Document.';
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Picking,Picking Complete,Pack';
            OptionMembers = Open,Picking,"Picking Complete",Pack;
            ToolTip = 'Specifies the Status of this Document. The Status is changing by the process.';
            trigger OnValidate()
            var
                ReOpenNotPossibleErr: Label 'Picking Carriage %1 cannot be reopened because packages are still assigned.', Comment = '%1 = Picking carriage no.';
            begin
                if (Status = Status::Open) and (xRec.Status <> xRec.Status::Open) then
                    if PickingCarriageFunctions_GC.CheckReOpenPickingCarriage(Rec) then
                        PickingCarriageFunctions_GC.PrepareReOpenPickingCarriage(Rec)
                    else
                        Error(ReOpenNotPossibleErr, "No.");
            end;
        }
        field(5; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the picking carriage belongs to the location.';
        }
        field(10; "Warehouse Activity Header Type"; Enum "Warehouse Activity Type")
        {
            Caption = 'Warehouse Activity Header Type';
            ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
        }
        field(11; "Warehouse Activity Header No."; Code[20])
        {
            Caption = 'Warehouse Activity Header No.';
            TableRelation = "Warehouse Activity Header"."No." where(Type = field("Warehouse Activity Header Type"));
            ToolTip = 'Specifies the type of warehouse activity, which assgined the picking carriage.';
        }
        field(50; "No. Of Container"; Integer)
        {
            CalcFormula = count("BET FN Picking Carriage Line" where("Document No." = field("No.")));
            Caption = 'No. Of Container';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of Container to a picking carriage.';
        }
        field(51; "No. Of Container in Used"; Integer)
        {
            CalcFormula = count("BET FN Picking Carriage Line" where("Document No." = field("No."),
                                                               "Package Header exists" = const(true)));
            Caption = 'No. Of Container in Used';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the no. of Container to a picking carriage which are in use.';
        }
        field(100; "Handover Pack User ID"; Code[50])
        {
            Caption = 'Handover Pack User ID';
        }
        field(101; "Handover Pack Date"; Date)
        {
            Caption = 'Handover Pack Date';
        }
        field(102; "Handover Pack Time"; Time)
        {
            Caption = 'Handover Pack Time';
        }
        field(103; "User-ID Picking"; Code[50])
        {
            Caption = 'User-ID Picking';
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            ToolTip = 'Specifies the User, who create this document.';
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
            OptionCaption = 'Multi Order,One Item Order';
            OptionMembers = "Multi Order","One Item Order";
            ToolTip = 'Specifies the Typ of Picking Carriage.';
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
        PickingCarriageFunctions_GC: Codeunit "BET FN Picking Carriage Funcs";
}

