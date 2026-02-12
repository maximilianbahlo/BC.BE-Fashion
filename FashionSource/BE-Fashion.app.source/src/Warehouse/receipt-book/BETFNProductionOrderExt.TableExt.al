/// <summary>
/// [receipt-book]
/// Modules: 
/// </summary>
tableextension 5079207 "BET FN Production Order Ext" extends "Production Order"
{
    fields
    {
        field(5138661; "BET FN Remaining Quantity Base"; Decimal)
        {

            CalcFormula = sum("Prod. Order Line"."Remaining Qty. (Base)" where(Status = field(Status),
                                                                                "Prod. Order No." = field("No.")));
            Caption = 'Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138662; "BET FN Finished Quantity Base"; Decimal)
        {

            CalcFormula = sum("Prod. Order Line"."Finished Qty. (Base)" where(Status = field(Status),
                                                                               "Prod. Order No." = field("No.")));
            Caption = 'Finished Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5138663; "BET FN Split"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Splitted';
        }
        field(5138664; "BET FN Source No Fashion"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Fashion';

            trigger OnValidate()
            var
                Family_LT: Record Family;
                Item_LT: Record Item;
                SalesHeader_LT: Record "Sales Header";
                DimensionManagement: Codeunit DimensionManagement;
                DimSource: List of [Dictionary of [Integer, Code[20]]];
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
                // Fashion..
                if "Source No." <> xRec."Source No." then
                    CheckProdOrderStatus(CopyStr(FieldCaption("Source No."), 1, 80));

                if "Source No." = '' then
                    exit;

                case "Source Type" of
                    "Source Type"::Item:
                        begin
                            Item_LT.Get("Source No.");
                            Item_LT.TestField(Blocked, false);
                            Description := Item_LT.Description;
                            "Description 2" := Item_LT."Description 2";
                            "Routing No." := Item_LT."Routing No.";
                            "Inventory Posting Group" := Item_LT."Inventory Posting Group";
                            "Gen. Prod. Posting Group" := Item_LT."Gen. Prod. Posting Group";
                            "Unit Cost" := Item_LT."Unit Cost";
                            DimensionManagement.AddDimSource(DimSource, Database::Item, "Source No.", true);
                            CreateDim(DimSource);
                        end;
                    "Source Type"::Family:
                        begin
                            Family_LT.Get("Source No.");
                            Description := Family_LT.Description;
                            "Description 2" := Family_LT."Description 2";
                            "Routing No." := Family_LT."Routing No.";
                            "Inventory Posting Group" := '';
                            "Gen. Prod. Posting Group" := '';
                            "Unit Cost" := 0;
                        end;
                    "Source Type"::"Sales Header":
                        begin
                            if Status = Status::Simulated then
                                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Quote, "Source No.")
                            else
                                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, "Source No.");
                            Description := SalesHeader_LT."Ship-to Name";
                            "Description 2" := SalesHeader_LT."Ship-to Name 2";
                            "Routing No." := '';
                            "Inventory Posting Group" := '';
                            "Gen. Prod. Posting Group" := '';
                            "Gen. Bus. Posting Group" := SalesHeader_LT."Gen. Bus. Posting Group";
                            "Unit Cost" := 0;
                            "Location Code" := SalesHeader_LT."Location Code";
                            "Due Date" := SalesHeader_LT."Shipment Date";
                            "Ending Date-Time" := CreateDateTime(SalesHeader_LT."Shipment Date", 0T);
                        end;
                end;
                Validate(Description);
                InitRecord();
                UpdateDatetime();
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                  
            end;
        }
        field(5138665; "BET FN Ingredients Completed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ingredients completed';
        }
    }
}
