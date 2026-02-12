namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Inventory.Lot;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Setup;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Item;

table 5138725 "Default Lot Header"
{
    Caption = 'Default Lot Header';
    DataClassification = CustomerContent;
    DataCaptionFields = "No.", Description;
    LookupPageId = "Default Lot List";
    DrillDownPageId = "Default Lot List";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "Default Lot Detail Line" = rd,
                      tabledata "Default Lot Header" = r,
                      tabledata "Default Lot Line" = rd,
                      tabledata "Inventory Setup" = r,
                      tabledata "Item Category" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No. for the default lot header.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    InventorySetup.Get();
                    NoSeries.TestManual(InventorySetup."BET FN Default Lot Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description.';
            OptimizeForTextSearch = true;
        }
        field(3; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            ToolTip = 'Specifies the number series to use for the default lot code.';
            TableRelation = "No. Series";
        }
        field(4; "Source Type"; Enum "Lot Size Run Type")
        {
            Caption = 'Source Type';
            ToolTip = 'Specifies the source type.';

            trigger OnValidate()
            var
                DefaultLotHelper: Codeunit "Default Lot Helper";
            begin
                if (xRec."Source Type" <> Rec."Source Type") and (Rec."Source Code" <> '') then begin
                    DefaultLotHelper.CheckIfDefaultLotLinesWithQuantityExists(xRec);
                    Rec.Validate("Source Code", '');
                end;
            end;
        }
        field(5; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
            ToolTip = 'Specifies the source code.';
            TableRelation = if ("Source Type" = const("Size Run Group")) "BET FN Size Run Group"
            else
            if ("Source Type" = const("Size Run")) "BET FN Size Runs Total";

            trigger OnValidate()
            var
                DefaultLotHelper: Codeunit "Default Lot Helper";
            begin
                DefaultLotHelper.CheckIfDefaultLotLinesWithQuantityExists(Rec);
            end;
        }
        field(6; Blocked; Boolean)
        {
            Caption = 'Blocked';
            ToolTip = 'Specifies whether the default lot is blocked.';
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            ToolTip = 'Specifies the vendor no.';
            TableRelation = Vendor;
            OptimizeForTextSearch = true;
        }
        field(11; Division; Code[10])
        {
            Caption = 'Division Code';
            ToolTip = 'Specifies the Division.';
            TableRelation = "BET FN Division";
        }
        field(12; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            ToolTip = 'Specifies the Main Waregroup.';
            TableRelation = "BET FN Main Waregroup";
        }
        field(13; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            ToolTip = 'Specifies the item category code.';
            TableRelation = "Item Category";
            OptimizeForTextSearch = true;
            trigger OnValidate()
            var
                ItemCategory: Record "Item Category";
            begin
                if ItemCategory.Get("Item Category Code") then begin
                    Rec."Main Waregroup" := ItemCategory."BET FN Main Waregroup";
                    Rec.Division := ItemCategory."BET FN Division";
                end else begin
                    Rec."Main Waregroup" := '';
                    Rec.Division := '';
                end;
            end;
        }
        field(14; Brand; Code[10])
        {
            Caption = 'Brand Code';
            ToolTip = 'Specifies the Brand.';
            TableRelation = "BET FN Brand";
        }
        field(15; Season; Code[10])
        {
            Caption = 'Season Code';
            ToolTip = 'Specifies the Season.';
            TableRelation = "BET FN Season";
        }
        field(100; "Lot Quantity"; Decimal)
        {
            Caption = 'Lot Quantity';
            ToolTip = 'Specifies the quantity of the lot.';
            DecimalPlaces = 0 : 5;
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("Default Lot Detail Line".Quantity where("Default Lot No." = field("No.")));
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        DefaultLotHeader: Record "Default Lot Header";
        IsHandled: Boolean;
    begin
        IsHandled := false;

        OnBeforeOnInsert(Rec, IsHandled);
        if IsHandled then
            exit;

        if "No." = '' then begin
            InventorySetup.Get();
            InventorySetup.TestField("BET FN Default Lot Nos.");

            "No. Series" := InventorySetup."BET FN Default Lot Nos.";
            if NoSeries.AreRelated("No. Series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "No." := NoSeries.GetNextNo("No. Series");

            DefaultLotHeader.ReadIsolation(IsolationLevel::ReadUncommitted);
            DefaultLotHeader.SetLoadFields("No.");
            while DefaultLotHeader.Get("No.") do
                "No." := NoSeries.GetNextNo("No. Series");
        end;

        OnAfterOnInsert(Rec, xRec);
    end;

    trigger OnDelete()
    var
        DefaultLotLine: Record "Default Lot Line";
        DefaultLotDetailLine: Record "Default Lot Detail Line";
    begin
        DefaultLotLine.Reset();
        DefaultLotLine.SetRange("Default Lot No.", Rec."No.");
        if not DefaultLotLine.IsEmpty() then
            DefaultLotLine.DeleteAll();

        DefaultLotDetailLine.Reset();
        DefaultLotDetailLine.SetRange("Default Lot No.", Rec."No.");
        if not DefaultLotDetailLine.IsEmpty() then
            DefaultLotDetailLine.DeleteAll();
    end;

    var
        InventorySetup: Record "Inventory Setup";
        NoSeries: Codeunit "No. Series";

    internal procedure AssistEdit(OldDefaultLotHeader: Record "Default Lot Header"): Boolean
    var
        DefaultLotHeader: Record "Default Lot Header";
    begin
        InventorySetup.Get();
        DefaultLotHeader := Rec;
        InventorySetup.TestField("BET FN Default Lot Nos.");
        if NoSeries.LookupRelatedNoSeries(InventorySetup."BET FN Default Lot Nos.", OldDefaultLotHeader."No. Series", DefaultLotHeader."No. Series") then begin
            DefaultLotHeader."No." := NoSeries.GetNextNo(DefaultLotHeader."No. Series");
            Rec := DefaultLotHeader;
            exit(true);
        end;

        OnAfterAssistEdit(OldDefaultLotHeader);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnInsert(var Rec: Record "Default Lot Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterOnInsert(var Rec: Record "Default Lot Header"; var xRec: Record "Default Lot Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssistEdit(OldDefaultLotHeader: Record "Default Lot Header")
    begin
    end;
}
