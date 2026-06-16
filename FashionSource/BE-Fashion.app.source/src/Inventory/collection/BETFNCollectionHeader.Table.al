/// <summary>
/// [collection]
/// Modules: 
/// </summary>
table 5138708 "BET FN Collection Header"
{

    Caption = 'Collection Header';
    DrillDownPageId = "BET FN Collections List";
    LookupPageId = "BET FN Collections List";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions =
        tabledata "BET FN Collection Delivery Tms" = d,
        tabledata "BET FN Collection Line" = rd,
        tabledata "BET FN Colour" = r,
        tabledata "BET FN Colours Assigned" = ri,
        tabledata "BET FN PDM Setup" = r,
        tabledata "Item" = d;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    PDMSetup_GT.Get();
                    NoSeries.TestManual(PDMSetup_GT.Collections);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; Season; Code[10])
        {
            Caption = 'Season Code';
            TableRelation = "BET FN Season";
            ToolTip = 'Specifies the Season.';
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(5; Producer; Code[20])
        {
            Caption = 'Producer';
            TableRelation = Vendor;
            ToolTip = 'Specifies the Producer.';
        }
        field(6; "Producer Name"; Text[100])
        {

            CalcFormula = lookup(Vendor.Name where("No." = field(Producer)));
            Caption = 'Producer Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Producer Name.';
        }
        field(7; Theme; Code[20])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
            ObsoleteTag = '28.1';
            Caption = 'Theme';
            TableRelation = "BET FN Collection Themes";
            ToolTip = 'Specifies the Theme.';
        }
        field(8; "Theme Description"; Text[250])
        {
            ObsoleteState = Pending;
            ObsoleteReason = '#35451 Pending removal - Reason: deprecated (will be removed in [30.1])';
            ObsoleteTag = '28.1';
            CalcFormula = lookup("BET FN Collection Themes".Description where(Code = field(Theme)));
            Caption = 'Theme Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Theme Description.';
        }
        field(9; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            Editable = false;
            ToolTip = 'Specifies the Creation Date.';
        }
        field(12; "Program"; Code[20])
        {
            Caption = 'Program';
            TableRelation = "BET FN Program";
            ToolTip = 'Specifies the Program.';
        }
        field(13; "Brand Code"; Code[10])
        {
            Caption = 'Brand Code';
            NotBlank = true;
            TableRelation = "BET FN Brand";
            ToolTip = 'Specifies the Brand Code.';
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
    var
        CollDeliveryTerms_LT: Record "BET FN Collection Delivery Tms";
        CollectionLine_LT: Record "BET FN Collection Line";
        Item_LT: Record Item;
    begin
        CollectionLine_LT.Reset();
        CollectionLine_LT.SetRange("Collection No.", "No.");
        CollectionLine_LT.DeleteAll(true);

        if "No." <> '' then begin
            Item_LT.SetCurrentKey(Item_LT."BET FN Collection");
            Item_LT.SetRange(Item_LT."BET FN Collection", "No.");
            Item_LT.SetRange(Item_LT."BET FN Model Status", Item_LT."BET FN Model Status"::Preparation);
            Item_LT.DeleteAll(true);
        end;

        CollDeliveryTerms_LT.Reset();
        CollDeliveryTerms_LT.SetRange(CollDeliveryTerms_LT."Collection Code", "No.");
        CollDeliveryTerms_LT.DeleteAll();
    end;

    trigger OnInsert()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        PDMSetup_GT.Get();
        if "No." = '' then begin
            if PDMSetup_GT.Collections = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN PDM Setup", PDMSetup_GT.FieldNo(Collections));
            if NoSeries.AreRelated(PDMSetup_GT.Collections, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := PDMSetup_GT.Collections;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        "Creation Date" := WorkDate();
    end;

    var
        Collection_GT: Record "BET FN Collection Header";
        PDMSetup_GT: Record "BET FN PDM Setup";
        NoSeries: Codeunit "No. Series";

    /// <summary>
    /// AssistEdit.
    /// </summary>
    /// <param name="OldColl_PT">Record "BET FN Collection Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(OldColl_PT: Record "BET FN Collection Header"): Boolean
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Collection_GT := Rec;
        PDMSetup_GT.Get();
        if PDMSetup_GT.Collections = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN PDM Setup", PDMSetup_GT.FieldNo(Collections));
        if NoSeries.LookupRelatedNoSeries(PDMSetup_GT.Collections, OldColl_PT."No. Series",
           OldColl_PT."No. Series")
        then begin
            PDMSetup_GT.Get();
            if PDMSetup_GT.Collections = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN PDM Setup", PDMSetup_GT.FieldNo(Collections));
            Rec := Collection_GT;
            Rec."No." := NoSeries.GetNextNo(OldColl_PT."No. Series");
            exit(true);
        end;

    end;

    /// <summary>
    /// UpdateItem.
    /// </summary>
    /// <param name="Item_LP">VAR Record Item.</param>
    procedure UpdateItem(var Item_LP: Record Item)
    var
        CollectionLine_LT: Record "BET FN Collection Line";
        Colour_LT: Record "BET FN Colour";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if Item_LP."BET FN Collection" = '' then
            exit;

        CollectionLine_LT.Reset();
        CollectionLine_LT.SetRange("Collection No.", Item_LP."BET FN Collection");
        CollectionLine_LT.SetRange("Source Typ", CollectionLine_LT."Source Typ"::Haupwarengruppe);
        if CollectionLine_LT.Find('-') then
            repeat
                if not ColoursAssigned_LT.Get(Item_LP."No.", CollectionLine_LT."Source Code") then begin
                    ColoursAssigned_LT.Validate("Item No.", Item_LP."No.");
                    ColoursAssigned_LT.Validate("Colour Code", CollectionLine_LT."Source Code");
                    if Colour_LT.Get(CollectionLine_LT."Source Code") then
                        ColoursAssigned_LT."Colour Description" := Colour_LT.Description;
                    ColoursAssigned_LT.Insert();
                end;
            until CollectionLine_LT.Next() = 0;

    end;

    procedure PerformManualRelease()
    begin
        if Status = Status::Released then
            exit;

        Status := Status::Released;
        Modify(true);
    end;

    procedure Reopen()
    begin
        if Status = Status::Open then
            exit;

        Status := Status::Open;
        Modify(true);
    end;
}

