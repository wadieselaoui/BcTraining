// tableextension 50110 "Sales Line EcoParticipation" extends "Sales Line"
// {
//     trigger OnValidate()
//     var
//         EcoParticipationMgt: Codeunit "EcoParticipation Mgt";
//         EcoLine: Record "EcoParticipation Line Link";
//     begin
//         if Type = Type::Item then begin
//             EcoLine.Init();
//             EcoLine."Document Type" := "Document Type";
//             EcoLine."Document No." := "Document No.";
//             EcoLine."Line No." := "Line No.";
//             EcoLine."Item No." := "No.";
//             EcoLine.Quantity := Quantity;
//             EcoLine."Unit of Measure Code" := "Unit of Measure Code";

//             EcoParticipationMgt.CreateEcoParticipationLines(EcoLine);
//         end;
//     end;
// }
