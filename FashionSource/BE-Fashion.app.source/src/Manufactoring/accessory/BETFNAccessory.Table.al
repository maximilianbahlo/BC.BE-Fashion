/// <summary>
/// [accessory]
/// Modules: 
/// </summary>
table 5138701 "BET FN Accessory"
{
    Caption = 'Accessories';
    DrillDownPageId = "BET FN Accessory";
    LookupPageId = "BET FN Accessory";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Material Description" = rd;

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            ToolTip = 'Specifies the Description 2.';
        }
        field(4; Producer; Code[20])
        {
            Caption = 'Producer';
            TableRelation = Vendor;
            ValidateTableRelation = false;
            ToolTip = 'Specifies the Producer.';
        }
        field(5; "Producer Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field(Producer)));
            Caption = 'Producer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Producer Name.';
        }
        field(7; Class; Code[10])
        {
            Caption = 'Class';
            TableRelation = "BET FN Accessory Class";
            ToolTip = 'Specifies the Class.';
        }
        field(8; "Producer Comment"; Text[30])
        {
            Caption = 'Producer Comment';
            ToolTip = 'Specifies the Producer Comment.';
        }
        field(9; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(13; "Nos. Description Lines"; Integer)
        {
            CalcFormula = count("BET FN Material Description" where("Source Code" = field(Code),
                                                              Type = const(Accessoire)));
            Caption = 'Nos. Description Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Nos. Description Lines.';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNMaterialDescription: Record "BET FN Material Description";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecordRef: RecordRef;
    begin
        BETFNMaterialDescription.Reset();
        BETFNMaterialDescription.SetRange(Type, BETFNMaterialDescription.Type::Accessoire);
        BETFNMaterialDescription.SetRange("Source Code", Code);
        BETFNMaterialDescription.DeleteAll();

        // PDM
        RecordRef.GetTable(Rec);
        BETFNFashionDocumentMgt.RemoveDocumentsEx(RecordRef, false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}