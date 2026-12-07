classdef MatMulLayer1005 < nnet.layer.Layer & nnet.layer.Formattable
    % A custom layer auto-generated while importing an ONNX network.

    %#ok<*PROPLC>
    %#ok<*NBRAK>
    %#ok<*INUSL>
    %#ok<*VARARG>
    properties (Learnable)
    end

    properties (State)
    end

    properties
        Vars
        NumDims
    end


    methods(Static, Hidden)
        % Specify the path to the class that will be used for codegen
        function name = matlabCodegenRedirect(~)
            name = 'rete_impronta.coder.MatMulLayer1005';
        end
    end


    methods
        function this = MatMulLayer1005(name)
            this.Name = name;
            this.NumInputs = 2;
            this.OutputNames = {'x_MatMul_output_0'};
        end

        function [x_MatMul_output_0] = predict(this, x_Unsqueeze_output_0, x_Transpose_output_0)
            if isdlarray(x_Unsqueeze_output_0)
                x_Unsqueeze_output_0 = stripdims(x_Unsqueeze_output_0);
            end
            if isdlarray(x_Transpose_output_0)
                x_Transpose_output_0 = stripdims(x_Transpose_output_0);
            end
            x_Unsqueeze_output_0NumDims = 4;
            x_Transpose_output_0NumDims = 4;
            x_Unsqueeze_output_0 = rete_impronta.ops.permuteInputVar(x_Unsqueeze_output_0, ['as-is'], 0);
            x_Transpose_output_0 = rete_impronta.ops.permuteInputVar(x_Transpose_output_0, ['as-is'], 0);

            [x_MatMul_output_0, x_MatMul_output_0NumDims] = MatMulGraph1010(this, x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims, false);
            x_MatMul_output_0 = rete_impronta.ops.permuteOutputVar(x_MatMul_output_0, ['as-is'], 0);

            x_MatMul_output_0 = dlarray(single(x_MatMul_output_0), repmat('U', 1, max(2, x_MatMul_output_0NumDims)));
        end

        function [x_MatMul_output_0] = forward(this, x_Unsqueeze_output_0, x_Transpose_output_0)
            if isdlarray(x_Unsqueeze_output_0)
                x_Unsqueeze_output_0 = stripdims(x_Unsqueeze_output_0);
            end
            if isdlarray(x_Transpose_output_0)
                x_Transpose_output_0 = stripdims(x_Transpose_output_0);
            end
            x_Unsqueeze_output_0NumDims = 4;
            x_Transpose_output_0NumDims = 4;
            x_Unsqueeze_output_0 = rete_impronta.ops.permuteInputVar(x_Unsqueeze_output_0, ['as-is'], 0);
            x_Transpose_output_0 = rete_impronta.ops.permuteInputVar(x_Transpose_output_0, ['as-is'], 0);

            [x_MatMul_output_0, x_MatMul_output_0NumDims] = MatMulGraph1010(this, x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims, true);
            x_MatMul_output_0 = rete_impronta.ops.permuteOutputVar(x_MatMul_output_0, ['as-is'], 0);

            x_MatMul_output_0 = dlarray(single(x_MatMul_output_0), repmat('U', 1, max(2, x_MatMul_output_0NumDims)));
        end

        function [x_MatMul_output_0, x_MatMul_output_0NumDims1011] = MatMulGraph1010(this, x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims, Training)

            % Execute the operators:
            % MatMul:
            [x_MatMul_output_0, x_MatMul_output_0NumDims] = rete_impronta.ops.onnxMatMul(x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims);

            % Set graph output arguments
            x_MatMul_output_0NumDims1011 = x_MatMul_output_0NumDims;

        end

    end

end