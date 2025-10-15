tableextension 50100 SalesLineExt extends "Sales Line"
{
    fields
    {
        field(50100; "Blocked"; Boolean)
        {
            Caption = 'Verrouillé';
            DataClassification = ToBeClassified;
        }

        modify("No.")
        {
            trigger OnAfterValidate()
            var
                EcoPostingMgt: Codeunit "EcoParticipation Posting Mgt";
            begin
                if (Rec.Type = Rec.Type::Item) and (Rec."No." <> '') then
                    EcoPostingMgt.AddEcoParticipationLines(Rec);
            end;
        }
    }

    trigger OnAfterInsert()
    var
        EcoMgt: Codeunit "EcoParticipation Posting Mgt";
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(Rec."Document Type", Rec."Document No.");
        EcoMgt.UpdateTotalEcoParticipation(SalesHeader);
    end;

    trigger OnAfterDelete()
    var
        EcoMgt: Codeunit "EcoParticipation Posting Mgt";
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(Rec."Document Type", Rec."Document No.");
        EcoMgt.UpdateTotalEcoParticipation(SalesHeader);
    end;

    trigger OnBeforeModify()
    begin
        if Rec.Blocked then
            Error('Cette ligne d’éco-participation est verrouillée et ne peut pas être modifiée manuellement.');
    end;
}
