classdef Add_To_SoftmaxLayer1004 < nnet.layer.Layer & nnet.layer.Formattable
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
            this_cg = rete_impronta.coder.Add_To_SoftmaxLayer1004(mlInstance);
        end
        function this_ml = matlabCodegenFromRedirected(cgInstance)
            this_ml = rete_impronta.Add_To_SoftmaxLayer1004(cgInstance.Name);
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
        function this = Add_To_SoftmaxLayer1004(mlInstance)
            this.Name = mlInstance.Name;
            this.NumInputs = 2;
            this.OutputNames = {'x_Softmax_output_0'};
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

        function [x_Softmax_output_0] = predict(this, x_Mul_output_0__, x_Mul_1_output_0__)
            if isdlarray(x_Mul_output_0__)
                x_Mul_output_0_ = stripdims(x_Mul_output_0__);
            else
                x_Mul_output_0_ = x_Mul_output_0__;
            end
            if isdlarray(x_Mul_1_output_0__)
                x_Mul_1_output_0_ = stripdims(x_Mul_1_output_0__);
            else
                x_Mul_1_output_0_ = x_Mul_1_output_0__;
            end
            x_Mul_output_0NumDims = 3;
            x_Mul_1_output_0NumDims = 3;
            x_Mul_output_0 = rete_impronta.coder.ops.permuteInputVar(x_Mul_output_0_, ['as-is'], 0);
            x_Mul_1_output_0 = rete_impronta.coder.ops.permuteInputVar(x_Mul_1_output_0_, ['as-is'], 0);

            [x_Softmax_output_0__, x_Softmax_output_0NumDims__] = Add_To_SoftmaxGraph1008(this, x_Mul_output_0, x_Mul_1_output_0, x_Mul_output_0NumDims, x_Mul_1_output_0NumDims, false);
            x_Softmax_output_0_ = rete_impronta.coder.ops.permuteOutputVar(x_Softmax_output_0__, ['as-is'], 0);

            x_Softmax_output_0 = dlarray(single(x_Softmax_output_0_), repmat('U', 1, max(2, coder.const(x_Softmax_output_0NumDims__))));
        end

        function [x_Softmax_output_0, x_Softmax_output_0NumDims1009] = Add_To_SoftmaxGraph1008(this, x_Mul_output_0, x_Mul_1_output_0, x_Mul_output_0NumDims, x_Mul_1_output_0NumDims, Training)

            % Execute the operators:
            % Add:
            x_Add_output_0 = x_Mul_output_0 + x_Mul_1_output_0;
            x_Add_output_0NumDims = max(coder.const(x_Mul_output_0NumDims), coder.const(x_Mul_1_output_0NumDims));

            % Softmax:
            [x_Softmax_output_0, x_Softmax_output_0NumDims] = rete_impronta.coder.ops.onnxSoftmax13(x_Add_output_0, -1, coder.const(x_Add_output_0NumDims));

            % Set graph output arguments
            x_Softmax_output_0NumDims1009 = coder.const(x_Softmax_output_0NumDims);

        end

    end

end