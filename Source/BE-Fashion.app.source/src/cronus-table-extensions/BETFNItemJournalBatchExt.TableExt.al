/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407861 "BET FN Item Journal Batch Ext" extends "Item Journal Batch"
{
    fields
    {
        field(5079200; "BET FN Stockout Warning"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Stockout Warning';
            InitValue = true;
        }
        field(5232650; "BET FN Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            Description = 'FN WHS';
            TableRelation = Location.Code WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            var
                ItemJournalTemplate_LT: Record "Item Journal Template";
                ItemJournalBatch_LT: Record "Item Journal Batch";
                RecordAlreadyExistingErr: Label '%1 %2 for %3 %4 is already existing.', Comment = '%1, %2, %3, %4';
            begin
                // Fashion WHS...
                if "BET FN Location Code" <> '' then begin
                    ItemJournalTemplate_LT.Reset();
                    ItemJournalTemplate_LT.SetRange(Type, ItemJournalTemplate_LT.Type::"Phys. Inventory");
                    if ItemJournalTemplate_LT.Find('-') then
                        repeat
                            ItemJournalBatch_LT.Reset();
                            ItemJournalBatch_LT.SetRange("Journal Template Name", ItemJournalTemplate_LT.Name);
                            ItemJournalBatch_LT.SetRange("BET FN Location Code", "BET FN Location Code");
                            ItemJournalBatch_LT.SetFilter(Name, '<>%1', Name);
                            if ItemJournalBatch_LT.FindFirst() then
                                Error(RecordAlreadyExistingErr, ItemJournalBatch_LT.TableCaption(), ItemJournalBatch_LT.Name, FieldCaption("BET FN Location Code"), "BET FN Location Code");
                        until ItemJournalTemplate_LT.Next() = 0;
                end;
                // ...Fashion WHS
            end;
        }
        field(5232651; "BET FN Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
            Description = 'FN WHS';
        }
        field(5232652; "BET FN Inventory To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory To Date';
            Description = 'FN WHS';
        }
        field(5232653; "BET FN Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'FN WHS';
        }
    }
}
