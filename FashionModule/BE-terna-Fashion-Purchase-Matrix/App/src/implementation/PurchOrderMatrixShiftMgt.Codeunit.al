namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Foundation.Enums;

codeunit 5618880 "Purch Order Matrix Shift Mgt"
{
    Access = Public;

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Generates the captions for size fields based on the given step type and current size sequence. The size sequence will be shifted according to the step type, and the function will return true if the size sequence was shifted, or false if it remains the same.
    /// </summary>
    /// <param name="StepType">The type of step to apply to the size sequence.</param>
    /// <param name="MaxColumnCount">The maximum number of columns in the size sequence.</param>
    /// <param name="CurrStartSizeSequence">The current start of the size sequence.</param>
    /// <param name="CurrEndSizeSequence">The current end of the size sequence.</param>
    /// <param name="MaxSizeSequence">The maximum size sequence value.</param>
    /// <returns>True if the size sequence was shifted, false otherwise.</returns>
    procedure GenerateSizeCaptionsForSizeRun(StepType: Enum "Matrix Page Step Type"; MaxColumnCount: Integer; var CurrStartSizeSequence: Integer; var CurrEndSizeSequence: Integer; MaxSizeSequence: Integer): Boolean
    var
        Shifted: Boolean;
        InvalidStepTypeErr: Label 'The Step Type %1 is invalid in GenerateSizeCaptionsForSizeRun.', Comment = '%1 step type';
    begin
        case StepType of
            StepType::Initial, StepType::Same:
                Shifted := false;  // do nothing

            StepType::Next:
                Shifted := CalculateStep(MaxColumnCount, CurrStartSizeSequence, CurrEndSizeSequence, MaxSizeSequence, MaxColumnCount);

            StepType::Previous:
                Shifted := CalculateStep(MaxColumnCount, CurrStartSizeSequence, CurrEndSizeSequence, MaxSizeSequence, -MaxColumnCount);

            StepType::NextColumn:
                Shifted := CalculateStep(MaxColumnCount, CurrStartSizeSequence, CurrEndSizeSequence, MaxSizeSequence, 1);

            StepType::PreviousColumn:
                Shifted := CalculateStep(MaxColumnCount, CurrStartSizeSequence, CurrEndSizeSequence, MaxSizeSequence, -1);

            else
                Error(InvalidStepTypeErr, StepType);
        end;

        exit(Shifted);
    end;

    local procedure CalculateStep(MaxColumnCount: Integer; var CurrStartSizeSequence: Integer; var CurrEndSizeSequence: Integer; MaxSizeSequence: Integer; Step: Integer): Boolean
    var
        NewStartSizeSequence: Integer;
        NewEndSizeSequence: Integer;
    begin
        if Step = 0 then
            exit(false);

        NewStartSizeSequence := CurrStartSizeSequence + Step;
        NewEndSizeSequence := CurrEndSizeSequence + Step;

        // shift backwards
        if NewStartSizeSequence < 1 then begin
            NewStartSizeSequence := 1;
            NewEndSizeSequence := NewStartSizeSequence + MaxColumnCount - 1;
        end;

        if NewEndSizeSequence > MaxSizeSequence then begin
            NewEndSizeSequence := MaxSizeSequence;
            NewStartSizeSequence := NewEndSizeSequence - MaxColumnCount + 1;
        end;

        if (NewStartSizeSequence <> CurrStartSizeSequence) or (NewEndSizeSequence <> CurrEndSizeSequence) then begin
            CurrStartSizeSequence := NewStartSizeSequence;
            CurrEndSizeSequence := NewEndSizeSequence;
            exit(true);
        end;

        exit(false);
    end;
}