classdef MatMulLayer1005 < nnet.layer.Layer & nnet.layer.Formattable
    % A custom layer auto-generated while importing an ONNX network.
    %#codegen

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
        % Specify the properties of the class that will not be modified
        % after the first assignment.
        function p = matlabCodegenNontunableProperties(~)
            p = {
                % Constants, i.e., Vars, NumDims and all learnables and states
                'Vars'
                'NumDims'
                };
        end
    end


    methods(Static, Hidden)
        % Instantiate a codegenable layer instance from a MATLAB layer instance
        function this_cg = matlabCodegenToRedirected(mlInstance)
            this_cg = rete_impronta.coder.MatMulLayer1005(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.MatMulLayer1005(cgInstance.Name);
            if isstruct(cgInstance.Vars)
                names = fieldnames(cgInstance.Vars);
                for i=1:numel(names)
                    fieldname = names{i};
                    this_ml.Vars.(fieldname) = dlarray(cgInstance.Vars.(fieldname));
                end
            else
                this_ml.Vars = [];
            end
            this_ml.NumDims = cgInstance.NumDims;
        end
    end

    methods
        function this = MatMulLayer1005(mlInstance)
            this.Name = mlInstance.Name;
            this.NumInputs = 2;
            this.OutputNames = {'x_MatMul_output_0'};
            if isstruct(mlInstance.Vars)
                names = fieldnames(mlInstance.Vars);
                for i=1:numel(names)
                    fieldname = names{i};
                    this.Vars.(fieldname) = rete_impronta.coder.ops.extractIfDlarray(mlInstance.Vars.(fieldname));
                end
            else
                this.Vars = [];
            end

            this.NumDims = mlInstance.NumDims;
        end

        function [x_MatMul_output_0] = predict(this, x_Unsqueeze_output_0__, x_Transpose_output_0__)
            if isdlarray(x_Unsqueeze_output_0__)
                x_Unsqueeze_output_0_ = stripdims(x_Unsqueeze_output_0__);
            else
                x_Unsqueeze_output_0_ = x_Unsqueeze_output_0__;
            end
            if isdlarray(x_Transpose_output_0__)
                x_Transpose_output_0_ = stripdims(x_Transpose_output_0__);
            else
                x_Transpose_output_0_ = x_Transpose_output_0__;
            end
            x_Unsqueeze_output_0NumDims = 4;
            x_Transpose_output_0NumDims = 4;
            x_Unsqueeze_output_0 = rete_impronta.coder.ops.permuteInputVar(x_Unsqueeze_output_0_, ['as-is'], 0);
            x_Transpose_output_0 = rete_impronta.coder.ops.permuteInputVar(x_Transpose_output_0_, ['as-is'], 0);

            [x_MatMul_output_0__, x_MatMul_output_0NumDims__] = MatMulGraph1010(this, x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims, false);
            x_MatMul_output_0_ = rete_impronta.coder.ops.permuteOutputVar(x_MatMul_output_0__, ['as-is'], 0);

            x_MatMul_output_0 = dlarray(single(x_MatMul_output_0_), repmat('U', 1, max(2, coder.const(x_MatMul_output_0NumDims__))));
        end

        function [x_MatMul_output_0, x_MatMul_output_0NumDims1011] = MatMulGraph1010(this, x_Unsqueeze_output_0, x_Transpose_output_0, x_Unsqueeze_output_0NumDims, x_Transpose_output_0NumDims, Training)

            % Execute the operators:
            % MatMul:
            [x_MatMul_output_0, x_MatMul_output_0NumDims] = rete_impronta.coder.ops.onnxMatMul(x_Unsqueeze_output_0, x_Transpose_output_0, coder.const(x_Unsqueeze_output_0NumDims), coder.const(x_Transpose_output_0NumDims));

            % Set graph output arguments
            x_MatMul_output_0NumDims1011 = coder.const(x_MatMul_output_0NumDims);

        end

    end

end