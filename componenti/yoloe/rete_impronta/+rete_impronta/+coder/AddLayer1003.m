classdef AddLayer1003 < nnet.layer.Layer & nnet.layer.Formattable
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
            this_cg = rete_impronta.coder.AddLayer1003(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.AddLayer1003(cgInstance.Name);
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
        function this = AddLayer1003(mlInstance)
            this.Name = mlInstance.Name;
            this.NumInputs = 2;
            this.OutputNames = {'x_model_10_m_m_0_att'};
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

        function [x_model_10_m_m_0_att] = predict(this, x_model_10_m_m_0_a_7__, x_model_10_m_m_0__16__)
            if isdlarray(x_model_10_m_m_0_a_7__)
                x_model_10_m_m_0_a_7_ = stripdims(x_model_10_m_m_0_a_7__);
            else
                x_model_10_m_m_0_a_7_ = x_model_10_m_m_0_a_7__;
            end
            if isdlarray(x_model_10_m_m_0__16__)
                x_model_10_m_m_0__16_ = stripdims(x_model_10_m_m_0__16__);
            else
                x_model_10_m_m_0__16_ = x_model_10_m_m_0__16__;
            end
            x_model_10_m_m_0_a_7NumDims = 4;
            x_model_10_m_m_0__16NumDims = 4;
            x_model_10_m_m_0_a_7 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0_a_7_, ['as-is'], 0);
            x_model_10_m_m_0__16 = rete_impronta.coder.ops.permuteInputVar(x_model_10_m_m_0__16_, [4 3 1 2], 4);

            [x_model_10_m_m_0_att__, x_model_10_m_m_0_attNumDims__] = AddGraph1006(this, x_model_10_m_m_0_a_7, x_model_10_m_m_0__16, x_model_10_m_m_0_a_7NumDims, x_model_10_m_m_0__16NumDims, false);
            x_model_10_m_m_0_att_ = rete_impronta.coder.ops.permuteOutputVar(x_model_10_m_m_0_att__, [3 4 2 1], 4);

            x_model_10_m_m_0_att = dlarray(single(x_model_10_m_m_0_att_), 'SSCB');
        end

        function [x_model_10_m_m_0_att, x_model_10_m_m_0_attNumDims1007] = AddGraph1006(this, x_model_10_m_m_0_a_7, x_model_10_m_m_0__16, x_model_10_m_m_0_a_7NumDims, x_model_10_m_m_0__16NumDims, Training)

            % Execute the operators:
            % Add:
            x_model_10_m_m_0_att = x_model_10_m_m_0_a_7 + x_model_10_m_m_0__16;
            x_model_10_m_m_0_attNumDims = max(coder.const(x_model_10_m_m_0_a_7NumDims), coder.const(x_model_10_m_m_0__16NumDims));

            % Set graph output arguments
            x_model_10_m_m_0_attNumDims1007 = coder.const(x_model_10_m_m_0_attNumDims);

        end

    end

end