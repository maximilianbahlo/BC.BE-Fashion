namespace BeTerna.Fashion.WAIRConnector;

table 5241089 "WAIR Merch. Category Level"
{
    Access = Internal;
    Caption = 'WAIR Merchandise Category Level';
    Extensible = true;
    DataClassification = CustomerContent;
    DataPerCompany = true;
    LookupPageId = "WAIR Merch. Category Levels";
    DrillDownPageId = "WAIR Merch. Category Levels";
    Permissions =
        tabledata "WAIR Merch. Category Level" = r;

    fields
    {
        field(1; "Level No."; Integer)
        {
            MinValue = 1;
            Caption = 'Level No.';
            ToolTip = 'Specifies the level number of the merchandise category.', Comment = '%';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the merchandise category level.', Comment = '%';
        }
        field(3; "Fashion Item Hierarchy"; Enum "Fashion Item Hierarchy")
        {
            Caption = 'Fashion Item Hierarchy';
            ToolTip = 'Specifies the fashion item hierarchy associated with this merchandise category level.', Comment = '%';

            trigger OnValidate()
            var
                WAIRMerchCategoryLevel: Record "WAIR Merch. Category Level";
                FashionHierarchyErr: Label 'The Fashion Item Hierarchy %1 is already assigned to Level No. %2. Please choose a different Fashion Item Hierarchy or change the Level No. of the existing record.', Comment = '%1 = Field "Fashion Item Hierarchy", %2 = "Level No."';
            begin
                if "Fashion Item Hierarchy" <> xRec."Fashion Item Hierarchy" then begin
                    WAIRMerchCategoryLevel.Reset();
                    WAIRMerchCategoryLevel.SetRange("Fashion Item Hierarchy", "Fashion Item Hierarchy");
                    WAIRMerchCategoryLevel.SetFilter("Level No.", '<>%1', "Level No.");
                    WAIRMerchCategoryLevel.SetLoadFields("Level No.");
                    if WAIRMerchCategoryLevel.FindFirst() then
                        Error(FashionHierarchyErr, "Fashion Item Hierarchy", WAIRMerchCategoryLevel."Level No.");
                end;
            end;
        }

    }

    keys
    {
        key(PK; "Level No.")
        {
            Clustered = true;
        }
        key(Key2; "Fashion Item Hierarchy")
        {

        }
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming the Level No. field is not allowed because it is used as a key.';
    begin
        Error(RenameNotAllowedErr);
    end;
}