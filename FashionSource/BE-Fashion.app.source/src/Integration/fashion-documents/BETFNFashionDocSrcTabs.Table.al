/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5232724 "BET FN Fashion Doc Src Tabs"
{
    Caption = 'External Document Source Tables';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Fashion Documents Setup";
    DrillDownPageId = "BET FN Fashion Documents Setup";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Document" = r;

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Specifies the table id where external documents should be attached.';
        }
        field(2; "Source Table Name"; Text[30])
        {
            Caption = 'Table Name';
            CalcFormula = lookup(AllObj."Object Name" where("Object ID" = field("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the name of the source table.';
        }
        field(3; "No. of Assigned Att. Types"; Integer)
        {
            Caption = 'No. of Assigned Att. Types';
            CalcFormula = count("BET FN Fashion Doc Typ Assgd" where("Source Table" = field("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of assigned attachment types.';
        }
        field(6; "Show Colour Code"; Boolean)
        {
            Caption = 'Show Colour Code';
            ToolTip = 'Specifies if the colour code is visible in the external document list.';
        }
        field(7; "Show Output Sequence"; Boolean)
        {
            Caption = 'Show Output Sequence';
            ToolTip = 'Specifies if the output sequence is visible in the external document list.';
        }
        field(10; "Use Media on Source Table"; Boolean)
        {
            Caption = 'Use Media on Source Table';
            ToolTip = 'Specifies if the default image will also be stored on the media field of the item and colours assigned table.';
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
        ConfirmManagement: Codeunit "Confirm Management";
        ClearAllMediaFieldsQst: Label 'Do you want to clear all pictures on the source table?';
        UpdateAllMediaFieldsQst: Label 'Do you want to update all pictures on the source table?';
    begin
        if Rec."Use Media on Source Table" <> xRec."Use Media on Source Table" then
            if Rec."Use Media on Source Table" then begin
                BETFNFashionDocument.Reset();
                BETFNFashionDocument.SetRange("Source Table", Rec."Source Table No.");
                if not BETFNFashionDocument.IsEmpty() then
                    if ConfirmManagement.GetResponse(UpdateAllMediaFieldsQst, false) then
                        BETFNFashionDocumentMgt.UpdateMediaOnSourceTableForAllExternalDocuments(Rec)
                    else
                        if ConfirmManagement.GetResponse(ClearAllMediaFieldsQst, false) then
                            BETFNFashionDocumentMgt.DeleteMediaOnSourceTableForAllExternalDocuments(Rec)
            end;
    end;
}