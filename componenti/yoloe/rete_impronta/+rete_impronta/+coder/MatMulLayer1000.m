classdef MatMulLayer1000 < nnet.layer.Layer & nnet.layer.Formattable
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
            this_cg = rete_impronta.coder.MatMulLayer1000(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.MatMulLayer1000(cgInstance.Name);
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
        function this = MatMulLayer1000(mlInstance)
            this.Name = mlInstance.Name;
            this.NumInputs = 2;
            this.OutputNames = {'x_model_10_m_m_0_a_5'};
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

        function [x_model_10_m_m_0_a_5] = predict(this, x_model_10_m_m_0__15__, x_model_10_m_m_0__12__)
            if isdlarray(x_model_10_m_m_0__15__)
                x_model_10_m_m_0__15_ = stripdims(x_model_10_m_m_0__15__);
            else
                x_model_10_m_m_0__15_ = x_model_10_m_m_0__15__;
            end
            if isdlarray(x_model_10_m_m_0__12__)
                x_model_10_m_m_0__12_ = stripdims(x_model_10_m_m_0__12__);
            else
                x_model_10_m_m_0__12_ = x_model_10_m_m_0__12__;
            end
            x_model_10_m_m_0__15NumDims = 4;
            x_model_10_m_m_0__12NumDims = 4;
            x_model_10_m_m_0__15 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0__15_, ['as-is'], 0);
            x_model_10_m_m_0__12 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0__12_, ['as-is'], 0);

            [x_model_10_m_m_0_a_5__, x_model_10_m_m_0_a_5NumDims__] = MatMulGraph1000(this, x_model_10_m_m_0__15, x_model_10_m_m_0__12, x_model_10_m_m_0__15NumDims, x_model_10_m_m_0__12NumDims, false);
            x_model_10_m_m_0_a_5_ = rete_impronta.coder.ops.permuteOutputVar(x_model_10_m_m_0_a_5__, ['as-is'], 0);

            x_model_10_m_m_0_a_5 = dlarray(single(x_model_10_m_m_0_a_5_), repmat('U', 1, max(2, coder.const(x_model_10_m_m_0_a_5NumDims__))));
        end

        function [x_model_10_m_m_0_a_5, x_model_10_m_m_0_a_5NumDims1001] = MatMulGraph1000(this, x_model_10_m_m_0__15, x_model_10_m_m_0__12, x_model_10_m_m_0__15NumDims, x_model_10_m_m_0__12NumDims, Training)

            % Execute the operators:
            % MatMul:
            [x_model_10_m_m_0_a_5, x_model_10_m_m_0_a_5NumDims] = rete_impronta.coder.ops.onnxMatMul(x_model_10_m_m_0__15, x_model_10_m_m_0__12, coder.const(x_model_10_m_m_0__15NumDims), coder.const(x_model_10_m_m_0__12NumDims));

            % Set graph output arguments
            x_model_10_m_m_0_a_5NumDims1001 = coder.const(x_model_10_m_m_0_a_5NumDims);

        end

    end

end