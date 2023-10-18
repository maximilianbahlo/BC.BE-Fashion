/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5232724 "BET FN Fashion Doc Src Tabs"
{
    Caption = 'External Document Source Tables';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = const(Table));
        }
        field(2; "Source Table Name"; Text[30])
        {
            Caption = 'Table Name';
            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object ID" = FIELD("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "No. of Assigned Att. Types"; Integer)
        {
            Caption = 'No. of Assigned Att. Types';
            CalcFormula = Count("BET FN Fashion Doc Typ Assgd" WHERE("Source Table" = FIELD("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Show Colour Code"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Colour Code';
        }
        field(7; "Show Output Sequence"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Output Sequence';
        }
        field(10; "Use Media on Source Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Media on Source Table';
        }
    }

    keys
    {
        key(Key1; "Source Table No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        UpdateMediaFields();
    end;

    local procedure UpdateMediaFields()
    var
        BETFNFashionDocument: Record "BET FN Fashion Document";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        UpdateAllMediaFieldsQst: Label 'Do you want to update all pictures on the source table?', Comment = '%1';
        ClearAllMediaFieldsQst: Label 'Do you want to clear all pictures on the source table?', Comment = '%1';
    begin
        if Rec."Use Media on Source Table" <> xRec."Use Media on Source Table" then
            if Rec."Use Media on Source Table" then begin
                BETFNFashionDocument.Reset();
                BETFNFashionDocument.SetRange("Source Table", Rec."Source Table No.");
                if not BETFNFashionDocument.IsEmpty() then
                    if Confirm(UpdateAllMediaFieldsQst) then
                        BETFNFashionDocumentMgt.UpdateMediaOnSourceTableForAllExternalDocuments(Rec)
                    else
                        if Confirm(ClearAllMediaFieldsQst) then
                            BETFNFashionDocumentMgt.DeleteMediaOnSourceTableForAllExternalDocuments(Rec)
            end;
    end;
}