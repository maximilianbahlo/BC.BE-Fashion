namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;
using System.Environment;
using System.Reflection;

table 5594891 "No. Series Administration"
{
    Caption = 'No. Series Administration';
    DataClassification = CustomerContent;
    LookupPageId = "No. Series Administrations";
    DrillDownPageId = "No. Series Administrations";
    DataPerCompany = false;
    AllowInCustomizations = AsReadOnly;
    Access = Public;
    Extensible = true;
    Permissions =
        tabledata AllObjWithCaption = R,
        tabledata Field = R,
        tabledata "No. Series" = R,
        tabledata "No. Series Administration" = R, 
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
                ObjectKeyTxt: Label 'Object Type=%1, Object ID=%2', Comment = '%1 is the object type and %2 is the object ID.';
            begin
                TableRelationsMetadata.Reset();
                TableRelationsMetadata.SetRange("Related Table ID", Database::"No. Series");
                TableRelationsMetadata.SetFilter("Table Name", '@*setup*');
                TableRelationsMetadata.SetLoadFields("Table ID");
                if TableRelationsMetadata.FindSet(false) then
                    repeat
                        if not TempAllObjWithCaption.Get(TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID") then begin
                            if not AllObjWithCaption.Get(TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID") then
                                NoSeriesAdminErrorHelper.ThrowRecordNotFound(AllObjWithCaption.TableCaption(), StrSubstNo(ObjectKeyTxt, TempAllObjWithCaption."Object Type"::Table, TableRelationsMetadata."Table ID"));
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
                FieldKeyTxt: Label 'TableNo=%1, No.=%2', Comment = '%1 is the table number and %2 is the field number.';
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
                                NoSeriesAdminErrorHelper.ThrowRecordNotFound(Field.TableCaption(), StrSubstNo(FieldKeyTxt, TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No."));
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
        field(10; "No. Series Code"; Code[20])
        {
            Caption = 'No. Series Code';
            ToolTip = 'The code of the number series.';
            TableRelation = "No. Series".Code;
            ValidateTableRelation = false;
            NotBlank = true;

            trigger OnLookup()
            var
                NoSeries: Record "No. Series";
            begin
                Rec.TestField("Company Name");
                NoSeries.Reset();
                NoSeries.ChangeCompany(Rec."Company Name");
                if Page.RunModal(0, NoSeries) = Action::LookupOK then
                    Rec.Validate("No. Series Code", NoSeries.Code);
            end;
        }
        field(11; "No. Series Description"; Text[100])
        {
            Caption = 'No. Series Description';
            ToolTip = 'The description of the number series.';
        }
        field(12; "Default Nos."; Boolean)
        {
            Caption = 'Default Nos.';
            ToolTip = 'Indicates whether the number series is the default.';
        }
        field(13; "Manual Nos."; Boolean)
        {
            Caption = 'Manual Nos.';
            ToolTip = 'Indicates whether manual numbers are allowed.';
        }
        field(14; "Date Order"; Boolean)
        {
            Caption = 'Date Order';
            ToolTip = 'Indicates whether the number series is date ordered.';
        }
        field(15; Implementation; Enum "No. Series Implementation")
        {
            Caption = 'Implementation';
            ToolTip = 'Specifies the implementation method for the number series.';
        }
        field(20; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'The starting date for the number series.';

            trigger OnValidate()
            begin
                if (Rec."Starting Date" <> 0D) and (Rec."Starting Date" <> xRec."Starting Date") then begin
                    Rec.Validate("Last Date Used", 0D);
                    Rec.Validate("Last No. Used", '');
                end
            end;
        }
        field(21; "Starting No."; Code[20])
        {
            Caption = 'Starting No.';
            ToolTip = 'The starting number for the number series.';
        }
        field(22; "Ending No."; Code[20])
        {
            Caption = 'Ending No.';
            ToolTip = 'The ending number for the number series.';
        }
        field(23; "Warning No."; Code[20])
        {
            Caption = 'Warning No.';
            ToolTip = 'The warning number for the number series.';
        }
        field(24; "Increment-by No."; Integer)
        {
            Caption = 'Increment-by No.';
            ToolTip = 'The increment value for the number series.';
            InitValue = 1;
            MinValue = 1;
        }
        field(25; "Last No. Used"; Code[20])
        {
            Caption = 'Last No. Used';
            ToolTip = 'The last number used in the number series.';
        }
        field(26; "Last Date Used"; Date)
        {
            Caption = 'Last Date Used';
            ToolTip = 'The last date the number series was used.';
            trigger OnValidate()
            var
                LastDateUsedLowerStartingDateErr: Label 'The last date used cannot be earlier than the starting date.';
            begin

                if (Rec."Starting Date" <> 0D) and (Rec."Last Date Used" <> 0D) and (Rec."Last Date Used" < Rec."Starting Date") then
                    Error(LastDateUsedLowerStartingDateErr);
            end;
        }
        field(30; "No. Series Prefix Sequence"; Enum "No. Series Prefix Sequence")
        {
            Caption = 'No. Series Prefix Sequence';
            ToolTip = 'The sequence of prefix for the number series.';
            trigger OnValidate()
            begin
                NoSeriesAdminManagement.SetNoSeriesNos(Rec);
            end;
        }
        field(31; "No. Series Prefix"; Code[5])
        {
            Caption = 'No. Series Prefix';
            ToolTip = 'The prefix for the number series.';

            trigger OnValidate()
            begin
                NoSeriesAdminManagement.SetNoSeriesNos(Rec);
            end;
        }
        field(32; "No. Series Company Sign"; Code[5])
        {
            Caption = 'No. Series Company Sign';
            ToolTip = 'The company sign for the number series.';

            trigger OnValidate()
            begin
                NoSeriesAdminManagement.SetNoSeriesNos(Rec);
            end;
        }
        field(33; "No. Series Year Sign"; Code[4])
        {
            Caption = 'No. Series Year Sign';
            ToolTip = 'The year sign for the number series.';

            trigger OnValidate()
            begin
                NoSeriesAdminManagement.SetNoSeriesNos(Rec);
            end;
        }
        field(34; "No. Series No. Length"; Integer)
        {
            Caption = 'No. Series No. Length';
            ToolTip = 'The length of the number in the number series.';
            BlankZero = true;
            MinValue = 0;

            trigger OnValidate()
            begin
                NoSeriesAdminManagement.SetNoSeriesNos(Rec);
            end;

        }
        field(50; "To Process"; Boolean)
        {
            Caption = 'To Process';
            ToolTip = 'Indicates whether the number series administration record should be processed.';
        }
        field(51; Processed; Boolean)
        {
            Caption = 'Processed';
            ToolTip = 'Indicates whether the number series administration record has been processed.';

            trigger OnValidate()
            begin
                if Processed then begin
                    Rec.Validate("Processed (User)", CopyStr(UserId(), 1, MaxStrLen(Rec."Processed (User)")));
                    Rec.Validate("Processed (Date)", Today());
                    Rec.Validate("Processed (Time)", Time());
                end else begin
                    Rec.Validate("Processed (User)", '');
                    Rec.Validate("Processed (Date)", 0D);
                    Rec.Validate("Processed (Time)", 0T);
                end;
            end;
        }
        field(52; "Processed (User)"; Code[50])
        {
            Caption = 'Processed (User)';
            ToolTip = 'The user who processed the number series administration record.';
        }
        field(53; "Processed (Date)"; Date)
        {
            Caption = 'Processed (Date)';
            ToolTip = 'The date when the number series administration record was processed.';
        }
        field(54; "Processed (Time)"; Time)
        {
            Caption = 'Processed (Time)';
            ToolTip = 'The time when the number series administration record was processed.';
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
        key(Key1; "To Process", Processed)
        {
        }
    }

    var
        NoSeriesAdminManagement: Codeunit "No Series Admin Management";

}
