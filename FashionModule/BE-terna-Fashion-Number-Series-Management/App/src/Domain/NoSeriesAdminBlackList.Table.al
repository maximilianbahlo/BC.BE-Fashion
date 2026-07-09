namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;
using System.Environment;
using System.Reflection;

table 5594892 "No. Series Admin. Black List"
{
    Caption = 'No. Series Administration Black List';
    DataClassification = CustomerContent;
    LookupPageId = "No. Series Admin. Black List";
    DrillDownPageId = "No. Series Admin. Black List";
    DataPerCompany = false;
    AllowInCustomizations = AsReadOnly;
    Access = Public;
    Extensible = true;
    Permissions =
        tabledata AllObjWithCaption = R,
        tabledata Field = R,
        tabledata "No. Series Admin. Black List" = R,
        tabledata "Table Relations Metadata" = R;

    fields
    {
        field(1; "Company Name"; Text[50])
        {
            Caption = 'Company Name';
            ToolTip = 'The name of the company for which the number series administration record applies.';
            TableRelation = Company;
            NotBlank = true;
        }
        field(2; "Table No."; Integer)
        {
            Caption = 'Table No.';
            ToolTip = 'The number of the table for which the number series is defined.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
            NotBlank = true;

            trigger OnLookup()
            var
                TableRelationsMetadata: Record "Table Relations Metadata";
                AllObjWithCaption: Record AllObjWithCaption;
                TempAllObjWithCaption: Record AllObjWithCaption temporary;
                NoSeriesAdminErrorHelper: Codeunit "No Series Admin Error Helper";
                FieldTok: Label 'Object Type=%1, Object ID=%2', Locked = true;
            begin
                TableRelationsMetadata.Reset();
                TableRelationsMetadata.SetRange("Related Table ID", Database::"No. Series");
                TableRelationsMetadata.SetFilter("Table Name", '@*setup*');
                TableRelationsMetadata.SetLoadFields("Table ID");
                if TableRelationsMetadata.FindSet(false) then
                    repeat
                        if not TempAllObjWithCaption.Get(TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID") then begin
                            if not AllObjWithCaption.Get(TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID") then
                                NoSeriesAdminErrorHelper.ThrowRecordNotFound(AllObjWithCaption.TableCaption(), StrSubstNo(FieldTok, TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID"));
                            TempAllObjWithCaption.Init();
                            TempAllObjWithCaption := AllObjWithCaption;
                            TempAllObjWithCaption.Insert(false);
                        end;
                    until TableRelationsMetadata.Next() = 0;

                if TempAllObjWithCaption.FindFirst() then; // Make sure that the record is positioned on the first record before opening the lookup page
                if Page.RunModal(Page::"All Objects with Caption", TempAllObjWithCaption) = Action::LookupOK then
                    Rec.Validate("Table No.", TempAllObjWithCaption."Object ID");
            end;
        }
        field(3; "Field No."; Integer)
        {
            Caption = 'Field No.';
            ToolTip = 'The number of the field for which the number series is defined.';
            TableRelation = Field."No." where(TableNo = field("Table No."),
                                              Class = const(Normal),
                                              Type = const(Code));
            NotBlank = true;
            trigger OnLookup()
            var
                TableRelationsMetadata: Record "Table Relations Metadata";
                Field: Record "Field";
                TempField: Record "Field" temporary;
                NoSeriesAdminErrorHelper: Codeunit "No Series Admin Error Helper";
                FieldTok: Label 'TableNo=%1, No.=%2', Locked = true;
            begin
                Rec.TestField("Table No.");

                TableRelationsMetadata.Reset();
                TableRelationsMetadata.SetRange("Related Table ID", Database::"No. Series");
                TableRelationsMetadata.SetRange("Table ID", "Table No.");
                TableRelationsMetadata.SetLoadFields("Table ID", "Field No.");
                if TableRelationsMetadata.FindSet(false) then
                    repeat
                        if not TempField.Get(TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No.") then begin
                            if not Field.Get(TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No.") then
                                NoSeriesAdminErrorHelper.ThrowRecordNotFound(Field.TableCaption(), StrSubstNo(FieldTok, TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No."));
                            TempField.Init();
                            TempField := Field;
                            TempField.Insert(false);
                        end;
                    until TableRelationsMetadata.Next() = 0;

                if TempField.FindFirst() then; // Make sure that the record is positioned on the first record before opening the lookup page
                if Page.RunModal(Page::"Fields Lookup", TempField) = Action::LookupOK then
                    Rec.Validate("Field No.", TempField."No.");
            end;
        }
        field(100; "Table Caption"; Text[249])
        {
            Caption = 'Table Caption';
            ToolTip = 'The caption of the table.';
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                          "Object ID" = field("Table No.")));
            Editable = false;
        }
        field(101; "Field Caption"; Text[80])
        {
            Caption = 'Field Caption';
            ToolTip = 'The caption of the field.';
            FieldClass = FlowField;
            CalcFormula = lookup(Field."Field Caption" where(TableNo = field("Table No."),
                                                             "No." = field("Field No.")));
            Editable = false;
        }
        field(102; "Table Obsolete State"; Option)
        {
            Caption = 'Table Obsolete State';
            ToolTip = 'Shows the obsolete state of the table.';
            FieldClass = FlowField;
            CalcFormula = lookup("Table Metadata".ObsoleteState where(ID = field("Table No.")));
            Editable = false;
            OptionMembers = No,Pending,Removed;
        }
        field(103; "Field Obsolete State"; Option)
        {
            Caption = 'Field Obsolete State';
            ToolTip = 'Shows the obsolete state of the field.';
            FieldClass = FlowField;
            CalcFormula = lookup(Field.ObsoleteState where(TableNo = field("Table No."),
                                                             "No." = field("Field No.")));
            Editable = false;
            OptionMembers = No,Pending,Removed;
        }
    }

    keys
    {
        key(PK; "Company Name", "Table No.", "Field No.")
        {
            Clustered = true;
        }
    }
}
