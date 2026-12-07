classdef Add_To_SoftmaxLayer1004 < nnet.layer.Layer & nnet.layer.Formattable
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
            name = 'rete_impronta.coder.Add_To_SoftmaxLayer1004';
        end
    end


    methods
        function this = Add_To_SoftmaxLayer1004(name)
            this.Name = name;
            this.NumInputs = 2;
            this.OutputNames = {'x_Softmax_output_0'};
        end

        function [x_Softmax_output_0] = predict(this, x_Mul_output_0, x_Mul_1_output_0)
            if isdlarray(x_Mul_output_0)
                x_Mul_output_0 = stripdims(x_Mul_output_0);
            end
            if isdlarray(x_Mul_1_output_0)
                x_Mul_1_output_0 = stripdims(x_Mul_1_output_0);
            end
            x_Mul_output_0NumDims = 3;
            x_Mul_1_output_0NumDims = 3;
            x_Mul_output_0 = rete_impronta.ops.permuteInputVar(x_Mul_output_0, ['as-is'], 0);
            x_Mul_1_output_0 = rete_impronta.ops.permuteInputVar(x_Mul_1_output_0, ['as-is'], 0);

            [x_Softmax_output_0, x_Softmax_output_0NumDims] = Add_To_SoftmaxGraph1008(this, x_Mul_output_0, x_Mul_1_output_0, x_Mul_output_0NumDims, x_Mul_1_output_0NumDims, false);
            x_Softmax_output_0 = rete_impronta.ops.permuteOutputVar(x_Softmax_output_0, ['as-is'], 0);

            x_Softmax_output_0 = dlarray(single(x_Softmax_output_0), repmat('U', 1, max(2, x_Softmax_output_0NumDims)));
        end

        function [x_Softmax_output_0] = forward(this, x_Mul_output_0, x_Mul_1_output_0)
            if isdlarray(x_Mul_output_0)
                x_Mul_output_0 = stripdims(x_Mul_output_0);
            end
            if isdlarray(x_Mul_1_output_0)
                x_Mul_1_output_0 = stripdims(x_Mul_1_output_0);
            end
            x_Mul_output_0NumDims = 3;
            x_Mul_1_output_0NumDims = 3;
            x_Mul_output_0 = rete_impronta.ops.permuteInputVar(x_Mul_output_0, ['as-is'], 0);
            x_Mul_1_output_0 = rete_impronta.ops.permuteInputVar(x_Mul_1_output_0, ['as-is'], 0);

            [x_Softmax_output_0, x_Softmax_output_0NumDims] = Add_To_SoftmaxGraph1008(this, x_Mul_output_0, x_Mul_1_output_0, x_Mul_output_0NumDims, x_Mul_1_output_0NumDims, true);
            x_Softmax_output_0 = rete_impronta.ops.permuteOutputVar(x_Softmax_output_0, ['as-is'], 0);

            x_Softmax_output_0 = dlarray(single(x_Softmax_output_0), repmat('U', 1, max(2, x_Softmax_output_0NumDims)));
        end

        function [x_Softmax_output_0, x_Softmax_output_0NumDims1009] = Add_To_SoftmaxGraph1008(this, x_Mul_output_0, x_Mul_1_output_0, x_Mul_output_0NumDims, x_Mul_1_output_0NumDims, Training)

            % Execute the operators:
            % Add:
            x_Add_output_0 = x_Mul_output_0 + x_Mul_1_output_0;
            x_Add_output_0NumDims = max(x_Mul_output_0NumDims, x_Mul_1_output_0NumDims);

            % Softmax:
            [x_Softmax_output_0, x_Softmax_output_0NumDims] = rete_impronta.ops.onnxSoftmax13(x_Add_output_0, -1, x_Add_output_0NumDims);

            % Set graph output arguments
            x_Softmax_output_0NumDims1009 = x_Softmax_output_0NumDims;

        end

    end

end