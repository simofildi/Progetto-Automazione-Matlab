classdef SoftmaxLayer1001 < nnet.layer.Layer & nnet.layer.Formattable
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
            this_cg = rete_impronta.coder.SoftmaxLayer1001(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.SoftmaxLayer1001(cgInstance.Name);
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
        function this = SoftmaxLayer1001(mlInstance)
            this.Name = mlInstance.Name;
            this.OutputNames = {'x_model_10_m_m_0__10'};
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

        function [x_model_10_m_m_0__10] = predict(this, x_model_10_m_m_0_a_6__)
            if isdlarray(x_model_10_m_m_0_a_6__)
                x_model_10_m_m_0_a_6_ = stripdims(x_model_10_m_m_0_a_6__);
            else
                x_model_10_m_m_0_a_6_ = x_model_10_m_m_0_a_6__;
            end
            x_model_10_m_m_0_a_6NumDims = 4;
            x_model_10_m_m_0_a_6 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0_a_6_, ['as-is'], 0);

            [x_model_10_m_m_0__10__, x_model_10_m_m_0__10NumDims__] = SoftmaxGraph1002(this, x_model_10_m_m_0_a_6, x_model_10_m_m_0_a_6NumDims, false);
            x_model_10_m_m_0__10_ = rete_impronta.coder.ops.permuteOutputVar(x_model_10_m_m_0__10__, ['as-is'], 0);

            x_model_10_m_m_0__10 = dlarray(single(x_model_10_m_m_0__10_), repmat('U', 1, max(2, coder.const(x_model_10_m_m_0__10NumDims__))));
        end

        function [x_model_10_m_m_0__10, x_model_10_m_m_0__10NumDims1003] = SoftmaxGraph1002(this, x_model_10_m_m_0_a_6, x_model_10_m_m_0_a_6NumDims, Training)

            % Execute the operators:
            % Softmax:
            [x_model_10_m_m_0__10, x_model_10_m_m_0__10NumDims] = rete_impronta.coder.ops.onnxSoftmax13(x_model_10_m_m_0_a_6, -1, coder.const(x_model_10_m_m_0_a_6NumDims));

            % Set graph output arguments
            x_model_10_m_m_0__10NumDims1003 = coder.const(x_model_10_m_m_0__10NumDims);

        end

    end

end