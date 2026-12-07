classdef MatMulLayer1002 < nnet.layer.Layer & nnet.layer.Formattable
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
            this_cg = rete_impronta.coder.MatMulLayer1002(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.MatMulLayer1002(cgInstance.Name);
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
        function this = MatMulLayer1002(mlInstance)
            this.Name = mlInstance.Name;
            this.NumInputs = 2;
            this.OutputNames = {'x_model_10_m_m_0_a_4'};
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

        function [x_model_10_m_m_0_a_4] = predict(this, x_model_10_m_m_0__13__, x_model_10_m_m_0__14__)
            if isdlarray(x_model_10_m_m_0__13__)
                x_model_10_m_m_0__13_ = stripdims(x_model_10_m_m_0__13__);
            else
                x_model_10_m_m_0__13_ = x_model_10_m_m_0__13__;
            end
            if isdlarray(x_model_10_m_m_0__14__)
                x_model_10_m_m_0__14_ = stripdims(x_model_10_m_m_0__14__);
            else
                x_model_10_m_m_0__14_ = x_model_10_m_m_0__14__;
            end
            x_model_10_m_m_0__13NumDims = 4;
            x_model_10_m_m_0__14NumDims = 4;
            x_model_10_m_m_0__13 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0__13_, ['as-is'], 0);
            x_model_10_m_m_0__14 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0__14_, ['as-is'], 0);

            [x_model_10_m_m_0_a_4__, x_model_10_m_m_0_a_4NumDims__] = MatMulGraph1004(this, x_model_10_m_m_0__13, x_model_10_m_m_0__14, x_model_10_m_m_0__13NumDims, x_model_10_m_m_0__14NumDims, false);
            x_model_10_m_m_0_a_4_ = rete_impronta.coder.ops.permuteOutputVar(x_model_10_m_m_0_a_4__, ['as-is'], 0);

            x_model_10_m_m_0_a_4 = dlarray(single(x_model_10_m_m_0_a_4_), repmat('U', 1, max(2, coder.const(x_model_10_m_m_0_a_4NumDims__))));
        end

        function [x_model_10_m_m_0_a_4, x_model_10_m_m_0_a_4NumDims1005] = MatMulGraph1004(this, x_model_10_m_m_0__13, x_model_10_m_m_0__14, x_model_10_m_m_0__13NumDims, x_model_10_m_m_0__14NumDims, Training)

            % Execute the operators:
            % MatMul:
            [x_model_10_m_m_0_a_4, x_model_10_m_m_0_a_4NumDims] = rete_impronta.coder.ops.onnxMatMul(x_model_10_m_m_0__13, x_model_10_m_m_0__14, coder.const(x_model_10_m_m_0__13NumDims), coder.const(x_model_10_m_m_0__14NumDims));

            % Set graph output arguments
            x_model_10_m_m_0_a_4NumDims1005 = coder.const(x_model_10_m_m_0_a_4NumDims);

        end

    end

end