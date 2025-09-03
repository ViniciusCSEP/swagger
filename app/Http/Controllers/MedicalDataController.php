<?php

namespace App\Http\Controllers;

use OpenApi\Annotations as OA;
use Illuminate\Http\Request;
use App\Models\MedicalData;
use App\Models\User;
use Carbon\Carbon;

class MedicalDataController extends Controller
{
    /**
     * Create a new controller instance.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Função que recebe, valida e armazena os valores informados no request par novos registros de informações de saúde
     */

    /**
     * @OA\Post(
     *     path="/medical-data",
     *     tags={"medical-data"},
     *     summary="Criar registro medico",
     *     operationId="createMedicalData",
     *     @OA\Response(
     *         response="default",
     *         description="successful operation"
     *     ),
     *     @OA\RequestBody(
     *         description="Criar um registro médico",
     *         required=true,
     *         @OA\JsonContent(
     *              type="object",
     *              required={"presure_one", "presure_two", "glucose", "pain_level"},
     *              @OA\Property(
     *                  property="presure_one",
     *                  type="integer",
     *                  example="12"
     *              ),
     *              @OA\Property(
     *                  property="presure_two",
     *                  type="integer",
     *                  example="8"
     *              ),
     *              @OA\Property(
     *                  property="glucose",
     *                  type="integer",
     *                  example="79"
     *              ),
     *              @OA\Property(
     *                  property="pain_level",
     *                  type="integer",
     *                  example="5"
     *              ),
     *              @OA\Property(
     *                  property="observation",
     *                  type="string",
     *                  example="Observação sobre o meu dia"
     *              ),
     *                  @OA\Property(
     *                  property="user_id",
     *                  type="integer",
     *                  example="3"
     *              ),
     *      ),
     *
     *      )
     *     )
     * )
     */
    public function store(Request $request)
    {
        $this->validate($request, [
            "presure_one" => "required",
            "presure_two" => "required",
            "glucose" => "required",
            "pain_level" => "required",
            "observation" => "required",
            "user_id" => "required",
        ]);

        $user = User::where('id', $request->user_id)->first();

        if($user){
            $data = MedicalData::create([
                "presure_one" => $request->presure_one,
                "presure_two" => $request->presure_two,
                "glucose" => $request->glucose,
                "pain_level" => $request->pain_level,
                "obsevation" => $request->observation,
                "user_id" => $request->user_id
            ]);

            return response()->json(['data' => $data], 200);
        }
       
        return response()->json(['message' => 'Usuário não encontrado'], 404);
    }

    /**
     * Função que busca valida os valores novos informados no request, busca pelo registro com o id informado e
     * atualiza com os valores novos.
     */

    /**
     * Atualiza um registro existente
     *
     * @OA\Put(
     *     path="/medical-data",
     *     tags={"medical-data"},
     *     operationId="updateMedicalData",
     *     @OA\Response(
     *         response=400,
     *         description="Id inválido"
     *     ),
     *     @OA\Response(
     *         response=404,
     *         description="Registro não encontrado"
     *     ),
     *     @OA\Response(
     *         response=405,
     *         description="Erro de validação"
     *     ),
     * @OA\RequestBody(
     *         description="Atualizar um registro médico",
     *         required=true,
     *         @OA\JsonContent(
     *              type="object",
     *              required={"id", "presure_two", "glucose", "pain_level"},
     *              @OA\Property(
     *                  property="id",
     *                  type="integer",
     *                  example="4"
     *              ),
     *              @OA\Property(
     *                  property="presure_one",
     *                  type="integer",
     *                  example="13"
     *              ),
     *              @OA\Property(
     *                  property="presure_two",
     *                  type="integer",
     *                  example="8"
     *              ),
     *              @OA\Property(
     *                  property="glucose",
     *                  type="integer",
     *                  example="79"
     *              ),
     *              @OA\Property(
     *                  property="pain_level",
     *                  type="integer",
     *                  example="5"
     *              ),
     *              @OA\Property(
     *                  property="observation",
     *                  type="string",
     *                  example="Observação sobre o meu dia"
     *              ),
     *      ),
     *      ),
     * )
     */
    public function update(Request $request)
    {
        $this->validate($request, [
            'presure_one' => 'required',
            'presure_two' => 'required',
            'glucose' => 'required',
            'pain_level' => 'required',
            'observation' => 'required',
            'id' => 'required'
        ]);

        $data = MedicalData::find($request->id);
        if(!$data){
            return response()->json(["message" => "Registro não encontrado"], 404);
        }
       $data->update([
                "presure_one" => $request->presure_one,
                "presure_two" => $request->presure_two,
                "glucose" => $request->glucose,
                "pain_level" => $request->pain_level,
                "obsevation" => $request->observation,
            ]);
            return response()->json(['data' => $data], 200);
    }

    /**
     * Função que busca pelo registro com o mesmo id que o informado e em caso de sucesso deleta ele do banco.
     */

    /**
     * @OA\Delete(
     *     path="/medical-data/{id}",
     *     tags={"medical-data"},
     *     summary="Deleta um registro",
     *     operationId="deleteMedicalData",
     *     @OA\Parameter(
     *         name="Authorization",
     *         in="header",
     *         required=false,
     *         @OA\Schema(
     *             type="string"
     *         )
     *     ),
     *     @OA\Parameter(
     *         name="id",
     *         in="path",
     *         description="Id do registro que deve ser deletado",
     *         required=true,
     *         @OA\Schema(
     *             type="integer",
     *             format="int64"
     *         ),
     *     ),
     *     @OA\Response(
     *         response=400,
     *         description="Id inválido",
     *     ),
     *     @OA\Response(
     *         response=404,
     *         description="Registro não encontrado",
     *     ),
     *      @OA\Response(
     *         response=200,
     *         description="Registro deletado",
     *     ),
     *     security={
     *         {"petstore_auth": {"write:pets", "read:pets"}}
     *     },
     * )
     */
    public function destroy($id)
    {
        $data = MedicalData::find($id);
        if ($data) {
            $data->delete();
            return response()->json(['message' => "Registro excluído."], 200);
        }
        return response()->json(['message' => "Registro não encontrado"], 404);
    }

    /**
     * Função que busca pelo registro com o id informado e retorna os seus dados.
     */

    /**
     * @OA\Get(
     *     path="/medical-data/{id}",
     *     tags={"medical-data"},
     *     summary="Ache um registro pelo seu id",
     *     description="Retorna todos os dados de um registro médico",
     *     operationId="getMedicalDataById",
     *     @OA\Parameter(
     *         name="id",
     *         in="path",
     *         description="Id do registro",
     *         required=true,
     *         @OA\Schema(
     *             type="integer",
     *             format="int64"
     *         )
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="Sucesso",
     *     ),
     *     @OA\Response(
     *         response=400,
     *         description="Id inválido"
     *     ),
     *     @OA\Response(
     *         response=404,
     *         description="Registro não encontrado"
     *     ),
     * )
     *
     * @param int $id
     */
    public function show($id)
    {
        $data = MedicalData::find($id);
        if ($data) {
            return response()->json(['data' => $data], 200);
        }
        return response()->json(['data' => "Registro não encontrado!"], 404);
    }

    /**
     * Função que busca pelos registros salvos com o id do usuário informado e os retorna.
     */

    /**
     * @OA\Get(
     *     path="/medical-data-index",
     *     tags={"medical-data"},
     *     summary="Registros do usuário",
     *     description="Retorna todos os registros de um usuário",
     *     operationId="getMedicalDataByUserId",
     *     @OA\Parameter(
     *         name="id",
     *         in="query",
     *         description="Id do registro",
     *         required=true,
     *         @OA\Schema(
     *             type="integer",
     *             format="int64"
     *         )
     *     ),
     *     @OA\Response(
     *         response=200,
     *         description="Sucesso",
     *     ),
     *     @OA\Response(
     *         response=400,
     *         description="Id inválido"
     *     ),
     *     @OA\Response(
     *         response=404,
     *         description="Registro não encontrado"
     *     ),
     * )
     *
     * @param int $id
     */
    public function index(Request $request)
    {
        $id = $request->input("id");
        $data = MedicalData::where('user_id', $id)->get();
        if ($data->isEmpty()) {
            return response()->json(['data' => 'Sem registros cadastrados nesse usuário'], 404);
        }

        return response()->json(['data' => $data], 200);
    }

}
