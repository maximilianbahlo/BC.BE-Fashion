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
            ObsoleteState = Pending;
            ObsoleteReason = '#34747 Feature is not used in projects and therefore not longer maintained.';
            ObsoleteTag = '25.1';
            DataClassification = CustomerContent;
            Caption = 'Stockout Warning';
            InitValue = true;
            ToolTip = 'Specifies if the Stockout Warning is active.';
        }
        field(5232650; "BET FN Location Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location.Code where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the Location Code.';
            trigger OnValidate()
            var
                ItemJournalBatch_LT: Record "Item Journal Batch";
                ItemJournalTemplate_LT: Record "Item Journal Template";
                RecordAlreadyExistingErr: Label '%1 %2 for %3 %4 is already existing.', Comment = '%1, %2, %3, %4';
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension                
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
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                
            end;
        }
        field(5232651; "BET FN Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(5232652; "BET FN Inventory To Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory To Date';
            ToolTip = 'Specifies the "Inventory To Date".';
        }
        field(5232653; "BET FN Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            ToolTip = 'Specifies the Document No.';
        }
    }
}
